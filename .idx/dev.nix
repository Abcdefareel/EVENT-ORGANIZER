    { pkgs, ... }: {
    channel = "stable-24.05";

    packages = [
        pkgs.zulu17
        pkgs.tomcat10
        pkgs.openjdk
        pkgs.wget
        pkgs.shc
        pkgs.gcc
    ];

    env = {
        JAVA_HOME = pkgs.zulu17;
        CATALINA_HOME = "${builtins.getEnv "HOME"}/tomcat-11";
        CATALINA_BASE = "${builtins.getEnv "HOME"}/tomcat-11";
    };



    services.mysql = {
        enable = true;
        package = pkgs.mariadb;
    };

    idx = {
        extensions = [
        # Paket lengkap Java & JSP
        "vscjava.vscode-java-pack"
        "oracle.oracle-java"
        "redhat.java"
        "vscjava.vscode-java-debug"
        "vscjava.vscode-java-dependency"
        "vscjava.vscode-java-test"
        "vscjava.vscode-maven"
        "vscjava.vscode-gradle"

        # JSP Snippets & Syntax
        "ramejsp.jsp-dev-support" # JSP Language Support (snippets + highlighting)
        # Alternatif lain (pilihan opsional):
        # "J0hnMilt0n.vscode-jsp-clone"

        # Tailwind CSS
        "bradlc.vscode-tailwindcss"
        "imgildev.vscode-tailwindcss-snippets"

        # Database connectivity
        "cweijan.vscode-database-client2"
        "formulahendry.vscode-mysql"
        ];
        workspace = {
        onStart = {
            # command = '''
            #   TOMCAT_VERSION=9.0.80
            #   MAJOR=9
            #   TAR=apache-tomcat-$TOMCAT_VERSION.tar.gz
            #   URL=https://archive.apache.org/dist/tomcat/tomcat-$MAJOR/v$TOMCAT_VERSION/bin/$TAR

            #   if [ ! -f bin/catalina.sh ]; then
            #     echo "Download Tomcat $TOMCAT_VERSION..."
            #     wget -q $URL
            #     echo "Extract Here..."
            #     tar -xzf $TAR --strip-components=1 -C .
            #     rm $TAR
            #   fi
            # ''';
        };
        };
    };
    }