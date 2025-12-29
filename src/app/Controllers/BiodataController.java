package app.Controllers;

import java.io.IOException;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import app.App.Controller;
import app.Models.EventModel;

public class BiodataController extends Controller {
    private EventModel biodataEvent;

    public BiodataController() {
        this.biodataEvent = new EventModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        List<Map<String, Object>> listKlien = new ArrayList<>();
        
        try (ResultSet rs = this.biodataEvent.all()) {
            if (rs != null) {
                ResultSetMetaData metaData = rs.getMetaData();
                int columnCount = metaData.getColumnCount();
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    for (int i = 1; i <= columnCount; i++) {
                        row.put(metaData.getColumnName(i), rs.getObject(i));
                    }
                    listKlien.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("mitraList", listKlien);
        view("biodata-client", request, response);
    }
}