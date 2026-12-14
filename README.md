<!-- =================================================================
  README.md — Guía de colaboración LaTeX + GitHub
  Autómatas Industriales (3MV9) | Lista 2: Cinemática Directa
================================================================== -->

# Lista 2: Cinemática Directa — Autómatas Industriales (3MV9)

Repositorio colaborativo en **LaTeX** para el reporte de la Lista 2 (metodología de Denavit-Hartenberg, simulación en Robotics Toolbox de Peter Corke, manipuladores industriales Yaskawa/FANUC y propuesta de proyecto).

---

## 1. Estructura del proyecto

Cada problema e inciso está separado en su propio archivo `.tex` para evitar conflictos al mezclar cambios en GitHub.

```text
autlista2/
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
│   │   ├── a_rrr.tex              # ... hasta i_gmf_s400.tex
│   ├── ej2/                       # Problema 2: Interpolación y simulación
│   │   ├── ej2_index.tex          # Índice del Problema 2 (NO MODIFICAR)
│   │   ├── 00_metodologia_sim.tex
│   │   ├── a_rrr.tex              # ... hasta i_gmf_s400.tex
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

## 2. Macros y formato en LaTeX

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
Usa `\R` ($\mathbb{R}$), `\SO` ($\mathrm{SO}$), `\SE` ($\mathrm{SE}$), `\Rot` ($\operatorname{Rot}$), `\Trans` ($\operatorname{Trans}$) y `\atantwo` ($\operatorname{atan2}$).

---

## 3. Guía rápida de Git y GitHub

### ¿Qué significa cada operación?
- **`pull` (bajar):** Trae a tu computadora los cambios más recientes que el equipo ya integró en GitHub. **Haz siempre un `pull` antes de empezar a editar.**
- **`push` (subir):** Envía tus cambios guardados (*commits*) desde tu computadora hacia tu rama en GitHub.
- **`merge` (fusionar):** Une los cambios de tu rama dentro de la rama principal `main`. Lo haremos mediante un **Pull Request (PR)** en GitHub para verificar que no existan conflictos.

### Flujo de trabajo paso a paso

**1. Clonar el repositorio (solo la primera vez):**
```bash
git clone https://github.com/AleReyes2107/Automatas-Lista2.git
cd autlista2
```

**2. Actualizar `main` y crear tu propia rama antes de editar:**
```bash
git checkout main
git pull origin main
git checkout -b feat/ej1-a-rrr
```
*(Usa un nombre descriptivo para tu rama, por ejemplo `feat/ej2-d-rpr` o `feat/ej3-yaskawa`.)*

**3. Editar tu inciso, guardar cambios y subir tu rama:**
```bash
# Ver qué archivos modificaste
git status

# Agregar únicamente tus archivos (tu .tex, tus imágenes y tus códigos)
git add desarrollo/ej1/a_rrr.tex imagenes/ej1/ codigos/ej1/

# Crear el commit con un mensaje claro
git commit -m "feat(ej1): agrega tabla DH y matrices del robot RRR"

# Subir tu rama a GitHub
git push -u origin feat/ej1-a-rrr
```

**4. Hacer el `merge` en GitHub (Pull Request):**
1. Entra al repositorio en GitHub; aparecerá un botón verde **"Compare & pull request"**.
2. Verifica que la base sea `main` y que solo aparezcan tus archivos modificados.
3. Crea el Pull Request y avisa al equipo para aprobar y hacer **Merge pull request**.

---

## 4. Compilación local

En VS Code (con la extensión **LaTeX Workshop**) o desde la terminal (WSL/Linux/macOS con TeX Live):

```bash
latexmk -pdf main.tex
```

> **Nota:** `main.pdf` y los archivos temporales (`.aux`, `.log`, `.toc`, etc.) están en `.gitignore` a propósito para evitar conflictos binarios; no los subas al repositorio.

---

## 5. ¿Qué hacer si trabajas en Overleaf?

Si prefieres redactar y ver el PDF en Overleaf sin instalar LaTeX en tu computadora, sigue estos pasos:

### Redactar en Overleaf y subir solo tus archivos a GitHub
1. Descarga el proyecto base desde GitHub (**Code -> Download ZIP**) y súbelo a un proyecto en Overleaf para tener las macros y estilos listos.
2. Edita **únicamente** tu archivo `.tex` (ejemplo: `desarrollo/ej1/a_rrr.tex`) y prueba ahí tus imágenes.
3. Cuando termines, **no subas todo el ZIP de regreso a GitHub**. Solo descarga tu `.tex` modificado y tus imágenes/scripts nuevos:
   - Si usas Git local: reemplaza esos archivos en tu carpeta local (en tu rama) y haz `add`, `commit` y `push`.
   - Si no usas Git local: entra a GitHub, crea una rama nueva desde `main`, abre tu archivo `.tex` con el ícono de lápiz para pegar tu contenido, sube tus imágenes en `imagenes/ejX/` con **Add file -> Upload files** y abre un **Pull Request**.
