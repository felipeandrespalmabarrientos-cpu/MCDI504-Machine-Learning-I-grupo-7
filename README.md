# SIMCE Machine Learning — Grupo 7

Magíster en Ciencia de Datos e Inteligencia Artificial · MCDI504 · Fase 1

## Alcance actual
Base reproducible para cargar y explorar el dataset original SIMCE 4.º básico. La problemática, variable objetivo y tipo de modelamiento se definirán con el grupo. No se entrena ningún modelo ni se modifica el archivo original en esta etapa.

## Datos
Archivo esperado: `data/raw/simce4b2025_rbd_final.csv`.
Repositorio previo de referencia: https://github.com/jorge170102/f1_s01_evaluacion_entregable_grupo7
Ruta previa: `data/raw/simce4b2025_rbd_final.csv`.
Dimensiones históricas reportadas: 7.143 filas × 42 columnas. Confirmar con el archivo real y registrar la procedencia original (fuente, versión y condiciones de uso) antes de publicar los datos.

El ZIP inicial no incluye el CSV. Si ya tienes una copia local, colócala en `data/raw/`. Alternativamente, desde PowerShell, ejecuta `powershell -ExecutionPolicy Bypass -File .\scripts\importar_dataset.ps1` para copiar el archivo desde un clon temporal del repositorio anterior (requiere Git, red y acceso al repo). El script no sobrescribe el archivo existente. Si los datos no se pueden redistribuir, no los incluyas en el push; añade una regla de exclusión y documenta la obtención.

## Entorno (Windows / VS Code)

```powershell
py -3.14 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Si Python 3.14 o alguna dependencia no está disponible en el equipo, utilizar Python 3.12 o 3.13 con los mismos pasos. Abrir `notebooks/F1_Definición.ipynb`, seleccionar el kernel `.venv` y ejecutar todas las celdas.

## Estructura
- `data/raw/`: datos originales, sin editar.
- `data/processed/`: futuras transformaciones específicas para ML.
- `notebooks/`: notebook de definición y diagnóstico inicial.
- `docs/`: registro de decisiones técnicas e informe posterior.
- `outputs/`: resultados reproducibles.
- `scripts/`: importación del dataset desde el proyecto previo.

## Pendientes
Confirmar problemática, variable objetivo, predictores disponibles en el momento de predicción y diccionario de datos. Definir estrategia de validación y prevención de fuga de información antes de ajustar modelos. Registrar versiones exactas de dependencias después de instalar en el entorno real.
