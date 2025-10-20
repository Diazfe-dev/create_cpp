# create-cpp — Generador de proyectos C++ con CMake

Script en Bash para crear automáticamente la estructura base de un proyecto **C++** con soporte para **CMake** y **Makefile**.  
Permite generar un scaffolding completo con un solo comando, ideal para iniciar nuevos proyectos rápidamente.

---

## 🚀 Instalación global

### 🔹 Requisitos
- macOS o Linux con Bash/Zsh
- Permisos de escritura en `/usr/local/bin` o `/opt/homebrew/bin` (en Apple Silicon)
- `git` instalado

---

### 1️⃣ Clonar el repositorio

```bash
git clone https://github.com/Diazfe-dev/create_cpp.git
cd create-cpp
```

### 2️⃣ Dar permisos de ejecución

```bash
chmod +x create_cpp_project.sh
```

### 3️⃣ Instalar el script globalmente

#### 💡 Instalación global del sistema (recomendado)
#### Esto te permitirá ejecutar el comando create-cpp desde cualquier lugar.

#### **Intel macOS o Linux:**
```bash
sudo cp create_cpp_project.sh /usr/local/bin/create-cpp
```

#### **Asegurate de que ~/bin esté en tu $PATH:**
```bash 
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### 🧩 Uso

#### Crear un nuevo proyecto.
```bash
create-cpp MiProyecto
```
#### Por defecto se creará dentro del directorio actual.

### Crear un proyecto en una ruta específica.
```bash
create-cpp MiProyecto ~/Desktop
```

### Mostrar ayuda.
```bash
create-cpp -h
```


## 📁 Estructura generada.
```bash
MiProyecto/
├── main.cpp
├── src/
├── include/
├── output/
├── CMakeLists.txt
├── Makefile
├── README.md
└── .gitignore
```

## 🛠️ Compilación y ejecución

### 🔸 Usando CMake
```bash
mkdir build
cd build
cmake ..
make
./output/MiProyecto
```

### 🔸 Usando Make
```bash
make run
```

### ⚡ Alias opcional
#### **Podés crear un alias corto (por ejemplo cppnew) agregando esto a tu ~/.zshrc o ~/.bashrc:**
```bash
echo 'alias cppnew="create-cpp"' >> ~/.zshrc
source ~/.zshrc
```

Hecho con ❤️ por [Facundo Diaz](https://github.com/Diazfe-dev)