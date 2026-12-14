<!-- =================================================================
  README.md — Guía de colaboración LaTeX + GitHub (Windows / Linux)
  Autómatas Industriales (3MV9) | Lista 2: Cinemática Directa
================================================================== -->

# Lista 2: Cinemática Directa — Autómatas Industriales (3MV9)

Repositorio colaborativo en **LaTeX** para el reporte de la Lista 2 (metodología de Denavit-Hartenberg, simulación en Robotics Toolbox de Peter Corke, manipuladores industriales Yaskawa/FANUC y propuesta de proyecto).

---

## 1. Estructura del proyecto

Cada problema e inciso está separado en su propio archivo `.tex` para evitar conflictos al mezclar cambios en GitHub.

```text
Automatas-Lista2/
├── main.tex                       # Documento principal (NO MODIFICAR)
├── .gitignore                     # Ignora temporales de LaTeX y main.pdf
├── config/
│   ├── preambulo.tex              # Paquetes, macros y atajos matemáticos
│   ├── colors.tex                 # Colores IPN/UPIITA y estilos de código
│   └── portada.tex                # Portada institucional y encabezados
├── desarrollo/
│   ├── ej1/                       # Problema 1: Cinemática directa DH
│   │   ├── ej1_index.tex          # Índice del Problema 1 (NO MODIFICAR)
│   │   ├── 00_fundamentos_dh.tex
│   │   └── a_rrr.tex              # ... hasta i_gmf_s400.tex
│   ├── ej2/                       # Problema 2: Interpolación y simulación
│   │   ├── ej2_index.tex          # Índice del Problema 2 (NO MODIFICAR)
│   │   ├── 00_metodologia_sim.tex
│   │   └── a_rrr.tex              # ... hasta i_gmf_s400.tex
│   ├── ej3/ej3_yaskawa_ar1440.tex # Problema 3: Yaskawa AR1440
│   ├── ej4/ej4_fanuc_r2000ib.tex  # Problema 4: FANUC R-2000iB 210F
│   ├── ej5/ej5_propuesta_proyecto.tex
│   └── anexos/anexos_codigos.tex  # Importación automática de scripts
├── imagenes/
│   ├── portada/                   # Logos IPN y UPIITA
│   └── ej1/ ... ej5/              # Imágenes de cada problema
└── codigos/
    └── ej1/ ... ej5/              # Scripts .m (MATLAB) y .py (Python)
```

### Reglas de oro
1. **No modifiques `main.tex` ni archivos de otros integrantes.** Edita únicamente el `.tex` de los incisos que te correspondan.
2. **Nombres de archivo limpios:** Usa siempre minúsculas, sin espacios ni acentos (ejemplo: `a_rrr_dh.png`, nunca `Figura 1 á.png`).
3. **Aclaración del inciso `g)` (Figura 7):** Aunque el PDF de la tarea repite el título *"RRR con junta esférica"*, el diagrama corresponde a un **manipulador cartesiano (PPP) con junta esférica** (`g_ppp_esferica.tex`).

---

## 2. Programas necesarios (solo la primera vez)

### En Windows
1. **Git for Windows:** <https://git-scm.com/download/win> (deja las opciones predeterminadas).
2. **Visual Studio Code:** <https://code.visualstudio.com/>.
3. **MiKTeX:** <https://miktex.org/download>. Durante la instalación, elige **"Install missing packages on-the-fly: Yes"** para que descargue los paquetes faltantes automáticamente.
4. **Strawberry Perl:** <https://strawberryperl.com/> (requerido en Windows para que `latexmk` funcione dentro de LaTeX Workshop).

> Después de instalar Git, MiKTeX y Perl, **cierra y vuelve a abrir VS Code** para que reconozca los programas.

### En Linux / WSL (Ubuntu/Debian)
```bash
sudo apt update && sudo apt install -y git texlive-full
```

### Extensiones recomendadas en VS Code (Windows y Linux)
Abre **Extensiones** (`Ctrl+Shift+X`) e instala:
- **LaTeX Workshop** (`James-Yu.latex-workshop`): compila el proyecto y muestra el PDF al guardar.
- **Spanish - Code Spell Checker** (`streetsidesoftware.code-spell-checker-spanish`): corrector ortográfico opcional.

### Configurar tu nombre y correo en Git (una sola vez)
En VS Code abre **Terminal -> Nuevo terminal** (PowerShell en Windows o Bash en Linux/WSL) y ejecuta:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu-correo@ejemplo.com"
```

---

## 3. Macros y formato en LaTeX

El archivo `config/preambulo.tex` ya incluye comandos listos para mantener el mismo diseño en todo el reporte y evitar errores si falta algún archivo.

### Insertar imágenes (con posición fija `[H]`)
No es necesario escribir `\begin{figure}...\end{figure}` a mano. Usa:

```latex
% Con etiqueta para citarla en el texto con \ref{fig:...}
\importarfiguralabel[0.65]{imagenes/ej1/a_rrr_dh.png}{Diagrama DH del robot RRR.}{fig:ej1_a_dh}

% Sin etiqueta (el ancho [0.72] es opcional)
\importarfigura[0.70]{imagenes/ej2/a_rrr_especial.png}{Configuración especial en Peter Corke.}
```

### Anexar códigos de MATLAB o Python
**No pegues código directamente en tu `.tex`.** El archivo `desarrollo/anexos/anexos_codigos.tex` ya tiene preconfigurada la macro `\importarcodigos`. Solo guarda tu script en la carpeta correspondiente con el nombre exacto de tu inciso y aparecerá automáticamente al compilar:

- Problema 1: `codigos/ej1/a_rrr.m` o `codigos/ej1/a_rrr.py` (hasta `i_gmf_s400`)
- Problema 2: `codigos/ej2/a_rrr.m` o `codigos/ej2/a_rrr.py` (hasta `i_gmf_s400`)
- Problemas 3, 4 y 5: `codigos/ej3/ej3_yaskawa.m` (o `.py`), `codigos/ej4/ej4_fanuc.m`, `codigos/ej5/ej5_proyecto.m`

### Prefijos obligatorios para `\label{}`
Para evitar etiquetas repetidas entre compañeros, usa siempre el prefijo de tu problema e inciso:
- Figuras: `\label{fig:ej1_a_dh}`, `\label{fig:ej3_corke}`
- Tablas: `\label{tab:ej1_a_dh}`, `\label{tab:ej4_dh}`
- Ecuaciones: `\label{eq:ej1_a_T03}`

### Atajos matemáticos disponibles
Usa `\R` ($\mathbb{R}$), `\SO` ($\mathrm{SO}$), `\SE` ($\mathrm{SE}$), `\Rot` ($\mathrm{Rot}$), `\Trans` ($\mathrm{Trans}$) y `\atantwo` ($\mathrm{atan2}$).

---

## 4. Guía rápida de Git y GitHub

### Conceptos básicos: `pull`, `push` y `merge`
- **`git pull` (bajar y actualizar):** Descarga los cambios más recientes que el equipo integró en GitHub y los combina con tu copia local. **Haz siempre un `pull` de `main` antes de crear tu rama.**
- **`git push` (subir):** Envía tus commits guardados desde tu computadora hacia tu rama en GitHub.
- **`git merge` (fusionar):** Une el historial de una rama dentro de otra. Para integrar cambios a `main`, lo haremos mediante un **Pull Request (PR)** en GitHub para revisar que no haya conflictos.

### Paso 0: Clonar el repositorio (solo la primera vez)
> No descargues el proyecto como ZIP si vas a colaborar con Git, ya que un ZIP pierde la conexión con GitHub.

- **Desde VS Code:** Presiona `Ctrl+Shift+P` -> escribe **Git: Clone** -> pega `https://github.com/AleReyes2107/Automatas-Lista2.git` -> elige una carpeta -> haz clic en **Abrir**. (Si pide iniciar sesión en GitHub, autoriza VS Code en el navegador).
- **Desde terminal (PowerShell / Bash):**
  ```bash
  git clone [https://github.com/AleReyes2107/Automatas-Lista2.git](https://github.com/AleReyes2107/Automatas-Lista2.git)
  cd Automatas-Lista2
  ```

---

### Flujo de trabajo: Opción A (desde la interfaz de VS Code — sin comandos)

1. **Actualizar `main` y crear tu rama:**
   - Haz clic en el nombre de la rama en la esquina inferior izquierda de VS Code y selecciona `main`.
   - Abre el icono de **Control de código fuente** (barra lateral izquierda), pulsa `...` -> **Pull**.
   - Vuelve a hacer clic en `main` (esquina inferior izquierda) -> **Create new branch...** y escribe un nombre descriptivo (ejemplo: `feat/ej1-a-rrr`).
2. **Editar, guardar commit y subir:**
   - Edita **solo tu archivo** (ejemplo: `desarrollo/ej1/a_rrr.tex`), agrega tus imágenes en `imagenes/ejX/` y compila para verificar.
   - En **Control de código fuente**, pulsa **`+`** junto a tus archivos modificados para prepararlos.
   - Escribe un mensaje breve (ejemplo: `feat(ej1): agrega tabla DH del robot RRR`) y pulsa **Commit**.
   - Pulsa **Publish Branch** (la primera vez) o **Sync Changes / Push** para subir tu rama a GitHub.
3. **Abrir Pull Request:** Entra al repositorio en GitHub, pulsa **"Compare & pull request"** (verificando que el destino sea `main`), créalo y avisa al equipo para hacer **Merge**.

---

### Flujo de trabajo: Opción B (desde terminal: PowerShell, Git Bash o WSL)

**1. Actualizar `main` y crear tu rama:**
```bash
git switch main
git pull origin main
git switch -c feat/ej1-a-rrr
```

**2. Agregar solo tus archivos, hacer commit y subir tu rama:**
```bash
git status
git add desarrollo/ej1/a_rrr.tex imagenes/ej1/ codigos/ej1/
git commit -m "feat(ej1): agrega tabla DH y matrices del robot RRR"
git push -u origin feat/ej1-a-rrr
```
*(Si después haces más cambios en esa misma rama, repite `git add`, `git commit` y sube solo con `git push`).*

**3. Actualizar tu rama si `main` avanzó mientras trabajabas:**
```bash
git switch main
git pull origin main
git switch feat/ej1-a-rrr
git merge main
git push
```

**4. Integrar en GitHub:** Crea el **Pull Request** desde tu rama hacia `main` y solicita revisión.

---

### ¿Te equivocaste o apareció un conflicto?

- **Rompiste tu archivo y aún NO haces commit:** En VS Code pulsa el icono de flecha curva (**Descartar cambios**) sobre el archivo, o en terminal ejecuta:
  ```bash
  git restore desarrollo/ej1/a_rrr.tex
  ```
- **Ya hiciste commit (y push) de un error:** Consulta el código corto del commit con `git log --oneline` y deshazlo de forma segura con:
  ```bash
  git revert <codigo_del_commit>
  git push
  ```
- **Conflicto de merge:** Si por error dos personas editaron la misma línea, VS Code mostrará marcadores (`<<<<<<<`, `=======`, `>>>>>>>`) con los botones *Accept Current / Incoming / Both Changes*. Elige el contenido correcto, guarda, verifica que compile y haz `git add`, `git commit` y `git push`.

---

## 5. Compilar el documento (Windows y Linux)

> **Importante:** Aunque estés editando un subarchivo (como `desarrollo/ej1/a_rrr.tex`), **el documento principal que se compila siempre es `main.tex`**.

- **Desde VS Code (LaTeX Workshop):**
  1. Abre `main.tex` (o guarda tu subarchivo y ejecuta el comando).
  2. Presiona `Ctrl+Shift+P` -> **LaTeX Workshop: Build LaTeX project** (o usa el icono verde de ▶ en la barra de LaTeX).
  3. Para ver el resultado: `Ctrl+Shift+P` -> **LaTeX Workshop: View LaTeX PDF**.
  *(La primera vez en Windows con MiKTeX puede tardar 1–2 minutos mientras descarga paquetes automáticamente).*
- **Desde terminal:**
  ```bash
  latexmk -pdf main.tex
  ```

> **Nota:** `main.pdf` y los temporales (`.aux`, `.log`, `.toc`, etc.) están en `.gitignore` para evitar conflictos binarios; no los subas al repositorio.

---

## 6. ¿Prefieres trabajar en Overleaf?

Si no quieres instalar LaTeX en tu computadora, puedes redactar en Overleaf siguiendo estos pasos:

1. Descarga el proyecto base desde GitHub (**Code -> Download ZIP**) y súbelo a un proyecto nuevo en Overleaf para tener las macros y estilos listos.
2. Edita **únicamente** tu archivo `.tex` (ejemplo: `desarrollo/ej1/a_rrr.tex`) y prueba ahí tus imágenes.
3. Cuando termines, **no subas todo el ZIP de regreso a GitHub**. Descarga solo tu `.tex` modificado y tus imágenes/scripts nuevos:
   - **Con Git local:** Reemplaza esos archivos en tu carpeta clonada (dentro de tu rama) y haz `commit` + `push`.
   - **Sin Git local (directo en la web de GitHub):** Crea una rama nueva desde `main`, abre tu `.tex` con el ícono de lápiz para pegar tu contenido, sube tus imágenes en `imagenes/ejX/` con **Add file -> Upload files** y abre un **Pull Request**.
