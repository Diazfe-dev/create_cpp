#!/bin/bash

# Script para crear automáticamente un proyecto C++
# Uso: ./create_cpp_project.sh <nombre_del_proyecto> [ruta_destino]

# Función para mostrar ayuda
show_help() {
    echo "Script para crear automáticamente proyectos C++"
    echo ""
    echo "Uso:"
    echo "  ./create_cpp_project.sh <nombre_del_proyecto> [ruta_destino]"
    echo ""
    echo "Parámetros:"
    echo "  nombre_del_proyecto  : Nombre del proyecto a crear (obligatorio)"
    echo "  ruta_destino        : Directorio donde crear el proyecto (opcional)"
    echo "                        Si no se especifica, se crea en el directorio actual"
    echo ""
    echo "Ejemplos:"
    echo "  ./create_cpp_project.sh mi_proyecto"
    echo "  ./create_cpp_project.sh mi_proyecto /home/usuario/proyectos"
    echo "  ./create_cpp_project.sh mi_proyecto ~/Desktop"
}

# Verificar argumentos
if [ $# -eq 0 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    show_help
    exit 1
fi

PROJECT_NAME=$1
DESTINATION_PATH=${2:-.}  # Si no se proporciona ruta, usar directorio actual

# Expandir ~ si está presente en la ruta
DESTINATION_PATH=$(eval echo "$DESTINATION_PATH")

# Verificar que la ruta de destino existe
if [ ! -d "$DESTINATION_PATH" ]; then
    echo "Error: La ruta de destino '$DESTINATION_PATH' no existe."
    echo "¿Deseas crearla? (y/N)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        mkdir -p "$DESTINATION_PATH"
        echo "Directorio '$DESTINATION_PATH' creado."
    else
        echo "Operación cancelada."
        exit 1
    fi
fi

# Crear ruta completa del proyecto
PROJECT_FULL_PATH="$DESTINATION_PATH/$PROJECT_NAME"

# Verificar si el proyecto ya existe
if [ -d "$PROJECT_FULL_PATH" ]; then
    echo "Error: El proyecto '$PROJECT_NAME' ya existe en '$DESTINATION_PATH'"
    echo "¿Deseas sobrescribirlo? (y/N)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        rm -rf "$PROJECT_FULL_PATH"
        echo "Proyecto existente eliminado."
    else
        echo "Operación cancelada."
        exit 1
    fi
fi

# Crear directorio principal del proyecto
echo "Creando proyecto: $PROJECT_NAME"
echo "Ubicación: $PROJECT_FULL_PATH"
mkdir -p "$PROJECT_FULL_PATH"
cd "$PROJECT_FULL_PATH"

# Crear estructura de directorios
echo "Creando estructura de directorios..."
mkdir -p src
mkdir -p include
mkdir -p output

# Crear main.cpp con Hello World
echo "Generando main.cpp..."
cat > main.cpp << 'EOF'
#include <iostream>

int main() {
    std::cout << "Hello World!" << std::endl;
    return 0;
}
EOF

# Crear CMakeLists.txt básico
echo "Generando CMakeLists.txt..."
cat > CMakeLists.txt << EOF
cmake_minimum_required(VERSION 3.10)
project($PROJECT_NAME)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Incluir directorios de headers
include_directories(include)

# Buscar todos los archivos fuente
file(GLOB_RECURSE SOURCES "src/*.cpp")

# Crear ejecutable
add_executable(\${PROJECT_NAME} main.cpp \${SOURCES})

# Configurar directorio de salida
set_target_properties(\${PROJECT_NAME} PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY \${CMAKE_SOURCE_DIR}/output
)
EOF

# Crear makefile básico como alternativa
echo "Generando Makefile..."
cat > Makefile << EOF
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -Iinclude
TARGET = $PROJECT_NAME
SRCDIR = src
INCDIR = include
OUTDIR = output

# Buscar todos los archivos .cpp en src
SOURCES = \$(wildcard \$(SRCDIR)/*.cpp)
OBJECTS = \$(SOURCES:.cpp=.o)

# Regla principal
all: \$(OUTDIR)/\$(TARGET)

# Crear ejecutable
\$(OUTDIR)/\$(TARGET): main.cpp \$(OBJECTS) | \$(OUTDIR)
	\$(CXX) \$(CXXFLAGS) -o \$@ \$^

# Compilar archivos objeto
%.o: %.cpp
	\$(CXX) \$(CXXFLAGS) -c \$< -o \$@

# Crear directorio output si no existe
\$(OUTDIR):
	mkdir -p \$(OUTDIR)

# Limpiar archivos compilados
clean:
	rm -f \$(SRCDIR)/*.o
	rm -rf \$(OUTDIR)

# Compilar y ejecutar
run: \$(OUTDIR)/\$(TARGET)
	./\$(OUTDIR)/\$(TARGET)

.PHONY: all clean run
EOF

# Crear archivo README básico
echo "Generando README.md..."
cat > README.md << EOF
# $PROJECT_NAME

Proyecto C++ generado automáticamente.

## Estructura del proyecto

\`\`\`
$PROJECT_NAME/
├── main.cpp          # Archivo principal
├── src/              # Código fuente
├── include/          # Archivos de cabecera
├── output/           # Ejecutables compilados
├── CMakeLists.txt    # Configuración CMake
├── Makefile          # Configuración Make
└── README.md         # Este archivo
\`\`\`

## Compilación

### Usando CMake:
\`\`\`bash
mkdir build
cd build
cmake ..
make
\`\`\`

### Usando Make:
\`\`\`bash
make
\`\`\`

## Ejecución

### Con CMake:
\`\`\`bash
./output/$PROJECT_NAME
\`\`\`

### Con Make:
\`\`\`bash
make run
\`\`\`
EOF

# Crear archivo .gitignore
echo "Generando .gitignore..."
cat > .gitignore << 'EOF'
# Archivos compilados
*.o
*.obj
*.exe

# Directorios de build
build/
cmake-build-*/

# Archivos de IDEs
.vscode/
.idea/
*.user
*.suo
*.vcxproj*

# Archivos del sistema
.DS_Store
Thumbs.db
EOF

echo ""
echo "✅ Proyecto '$PROJECT_NAME' creado exitosamente!"
echo "📍 Ubicación: $PROJECT_FULL_PATH"
echo ""
echo "Estructura generada:"
echo "📁 $PROJECT_NAME/"
echo "   ├── 📄 main.cpp"
echo "   ├── 📁 src/"
echo "   ├── 📁 include/"
echo "   ├── 📁 output/"
echo "   ├── 📄 CMakeLists.txt"
echo "   ├── 📄 Makefile"
echo "   ├── 📄 README.md"
echo "   └── 📄 .gitignore"
echo ""
echo "Para compilar y ejecutar:"
echo "  cd \"$PROJECT_FULL_PATH\""
echo "  make run"
echo ""
echo "O usando CMake:"
echo "  cd \"$PROJECT_FULL_PATH\""
echo "  mkdir build && cd build"
echo "  cmake .. && make"
echo "  ../output/$PROJECT_NAME"
