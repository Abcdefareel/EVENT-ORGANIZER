#!/bin/bash

# =====================================================
#   WARNA (FOREGROUND + BACKGROUND BADGE)
# =====================================================
RESET="\e[0m"
BOLD="\e[1m"

# Background style badges
BG_ERROR="\e[41m\e[97m"      # Merah bg + putih teks
BG_WARN="\e[43m\e[30m"       # Kuning bg + hitam teks
BG_SUCCESS="\e[42m\e[30m"    # Hijau bg + hitam teks
BG_INFO="\e[44m\e[97m"       # Biru bg + putih teks

# Function badge printer
badge_error() { echo -e "${BG_ERROR}  [ERROR] $1  ${RESET}"; }
badge_warn() { echo -e "${BG_WARN}  [WARNING] $1  ${RESET}"; }
badge_success() { echo -e "${BG_SUCCESS}  [OK] $1  ${RESET}"; }
badge_info() { echo -e "${BG_INFO}  [INFO] $1  ${RESET}"; }

# Simple line
line() { echo -e "\e[36m──────────────────────────────────────────────────────${RESET}"; }

# Banner
banner() {
    echo -e "\e[35m${BOLD}"
    echo "──────────────────────────────────────────────────────"
    echo "              F R A M E W O R K - B E T A"
    echo "                J A V A - C L I / W E B"
    echo "                 By TryCatch Warriors"
    echo "──────────────────────────────────────────────────────"
    echo -e "${RESET}"
}

# =====================================================
#   MULAI SCRIPT
# =====================================================
clear
banner

echo -e "\e[33m${BOLD} 1.${RESET} WEB   – Compile + Build WAR + Restart Tomcat"
echo -e "\e[33m${BOLD} 2.${RESET} CLI   – Compile & Run Main.java"
line
echo ""

read -p "Pilih mode (1/2): " choice
echo -e "${RESET}"

# =====================================================
#   VALIDASI INPUT
# =====================================================
if [[ "$choice" != "1" && "$choice" != "2" ]]; then
    badge_error "Input tidak valid!"
    badge_warn "Gunakan angka 1 atau 2 saja."
    exit 1
fi

# =====================================================
#   PROJECT FOLDERS & TOMCAT CONFIG
# =====================================================
APP_DIR="src"
OUTPUT_DIR="WEB-INF/classes"
LIB_DIR="WEB-INF/lib"

# Lokasi Tomcat; ubah sesuai path Tomcat-mu
TOMCAT_INSTANCE_ROOT="$HOME/tomcat-11"
TOMCAT_HOME="$TOMCAT_INSTANCE_ROOT"
TOMCAT_STOP="$TOMCAT_HOME/bin/shutdown.sh"
CATALINA_RUN="$TOMCAT_HOME/bin/catalina.sh"

# =====================================================
#   PERSIAPAN
# =====================================================
badge_info "Membuat folder output..."
mkdir -p "$OUTPUT_DIR"

badge_info "Membersihkan file .class lama..."
find "$OUTPUT_DIR" -name "*.class" -delete 2>/dev/null

# =====================================================
#   MENGUMPULKAN LIBRARY
# =====================================================
badge_info "Mengumpulkan library (.jar)..."
CLASSPATH=""

LIB_LIST=($(ls "$LIB_DIR"/*.jar 2>/dev/null))
for f in "${LIB_LIST[@]}"; do
    CLASSPATH="$CLASSPATH:$f"
done
CLASSPATH="$CLASSPATH:$OUTPUT_DIR"

badge_success "Classpath siap!"
echo ""

# =====================================================
#   TABEL LIST LIBRARY (TIDAK DIHAPUS)
# =====================================================
badge_info "Library yang ditemukan:"
if [ ${#LIB_LIST[@]} -eq 0 ]; then
    badge_warn "Tidak ada file .jar di folder lib."
else
    echo -e "\e[35m"
    echo "┌───────┬──────────────────────────────────────────────────────────────┐"
    echo "│  No   │ Nama File JAR                                                │"
    echo "├───────┼──────────────────────────────────────────────────────────────┤"

    index=1
    for jarfile in "${LIB_LIST[@]}"; do
        filename=$(basename "$jarfile")
        printf "│ %5d │ %-60s │\n" "$index" "$filename"
        index=$((index+1))
    done

    echo "└───────┴──────────────────────────────────────────────────────────────┘"
    echo -e "${RESET}"
fi

# =====================================================
#   MENGUMPULKAN FILE JAVA
# =====================================================
badge_info "Mengumpulkan file .java..."

rm -f sources.txt
find "$APP_DIR" -name "*.java" >> sources.txt 2>/dev/null

if [[ -f "Env.java" ]]; then
    echo "Env.java" >> sources.txt
    badge_info "Env.java ditambahkan."
fi

if [[ -f "Main.java" ]]; then
    echo "Main.java" >> sources.txt
fi

echo ""

# =====================================================
#   MODE WEB
# =====================================================
if [ "$choice" == "1" ]; then
    badge_info "MODE WEB DIPILIH"
    badge_info "Compiling..."
    javac -cp "$CLASSPATH" -d "$OUTPUT_DIR" @sources.txt

    if [ $? -ne 0 ]; then
        badge_error "Kompilasi gagal!"
        exit 1
    fi
    badge_success "Kompilasi berhasil!"
    echo ""

    # =====================================================
    #   PACKAGE MENJADI WAR
    # =====================================================
    WAR_NAME="app.war"
    badge_info "Membuat file WAR..."
    rm -f "$WAR_NAME"
    jar cvf "$WAR_NAME" -C . .

    if [ $? -ne 0 ]; then
        badge_error "Gagal membuat WAR!"
        exit 1
    fi
    badge_success "WAR berhasil dibuat: $WAR_NAME"

    # =====================================================
    #   COPY KE TOMCAT WEBAPPS
    # =====================================================
    badge_info "Menyalin WAR ke Tomcat webapps..."
    cp "$WAR_NAME" "$TOMCAT_INSTANCE_ROOT/webapps/"

    if [ $? -ne 0 ]; then
        badge_error "Gagal menyalin WAR ke webapps!"
        exit 1
    fi
    badge_success "WAR berhasil dicopy ke $TOMCAT_INSTANCE_ROOT/webapps/"

    # =====================================================
    #   RESTART TOMCAT
    # =====================================================
    line
    badge_info "Restarting Tomcat..."
    line
    "$TOMCAT_STOP"
    sleep 3
    CATALINA_BASE="$TOMCAT_INSTANCE_ROOT" "$CATALINA_RUN" run
    line
    badge_success "BUILD + WAR + RESTART TOMCAT SELESAI!"
    line
fi

# =====================================================
#   MODE CLI
# =====================================================
if [ "$choice" == "2" ]; then
    badge_info "MODE CLI DIPILIH"
    badge_info "Compiling..."
    javac -cp "$CLASSPATH" -d "$OUTPUT_DIR" @sources.txt

    if [ $? -ne 0 ]; then
        badge_error "Kompilasi Main.java gagal!"
        exit 1
    fi

    badge_success "Kompilasi selesai!"
    clear
    badge_info "Menjalankan program..."
    echo ""
    java -cp "$CLASSPATH" Main
    echo ""
    badge_success "CLI SELESAI!"
fi
