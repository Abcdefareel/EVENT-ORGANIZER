package app.App;

import java.io.IOException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import app.Config.Routes;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class FrontController extends HttpServlet {

    public static class Route {
        private Class<?> controllerClass;
        private String methodName;

        public Route(Class<?> controllerClass, String methodName) {
            this.controllerClass = controllerClass;
            this.methodName = methodName;
        }

        public Route(Class<?> controllerClass) {
            this(controllerClass, "IndexWEB");
        }

        public Class<?> getControllerClass() {
            return controllerClass;
        }

        public String getMethodName() {
            return methodName;
        }
    }

    private Map<String, Route> staticRoutes;
    
    private static class DynamicRoute {
        Pattern pattern;
        Route route;
        List<String> paramNames;
    }
    private List<DynamicRoute> dynamicRoutes;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        staticRoutes = new HashMap<>();
        dynamicRoutes = new ArrayList<>();

        Map<String, Route> definedRoutes = Routes.get();

        Pattern paramPattern = Pattern.compile("\\{(\\w+)\\}");

        for (Map.Entry<String, Route> entry : definedRoutes.entrySet()) {
            String urlPattern = entry.getKey();
            Matcher paramMatcher = paramPattern.matcher(urlPattern);

            if (paramMatcher.find()) {
                List<String> paramNames = new ArrayList<>();
                StringBuffer regexSb = new StringBuffer("^");
                do {
                    paramNames.add(paramMatcher.group(1));
                    paramMatcher.appendReplacement(regexSb, "([^/]+)");
                } while (paramMatcher.find());
                paramMatcher.appendTail(regexSb);
                regexSb.append("$");

                DynamicRoute dynamicRoute = new DynamicRoute();
                dynamicRoute.pattern = Pattern.compile(regexSb.toString());
                dynamicRoute.route = entry.getValue();
                dynamicRoute.paramNames = paramNames;
                dynamicRoutes.add(dynamicRoute);
            } else {
                staticRoutes.put(urlPattern, entry.getValue());
            }
        }
    }

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        Route route = null;

        route = staticRoutes.get(path);

        if (route == null) {
            for (DynamicRoute dynamicRoute : dynamicRoutes) {
                Matcher matcher = dynamicRoute.pattern.matcher(path);
                if (matcher.matches()) {
                    route = dynamicRoute.route;
                    for (int i = 0; i < dynamicRoute.paramNames.size(); i++) {
                        String paramName = dynamicRoute.paramNames.get(i);
                        String paramValue = matcher.group(i + 1);
                        request.setAttribute(paramName, paramValue);
                    }
                    break;
                }
            }
        }

        if (route == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "No route configured for: " + path);
            return;
        }

        try {
            Class<?> controllerClass = route.getControllerClass();
            String methodName = route.getMethodName();

            Object controllerInstance = controllerClass.getDeclaredConstructor().newInstance();
            Method method = controllerClass.getMethod(methodName, HttpServletRequest.class, HttpServletResponse.class);
            method.invoke(controllerInstance, request, response);
            
        } catch (NoSuchMethodException e) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Method '" + route.getMethodName() + "' not found in controller '" + route.getControllerClass().getSimpleName() + "'");
        } catch (Exception e) {
            throw new ServletException("Error dispatching route: " + path, e);
        }
    }
}
