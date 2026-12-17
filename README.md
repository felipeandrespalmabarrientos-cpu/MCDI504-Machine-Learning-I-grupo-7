# SIMCE Machine Learning — Grupo 7

Magíster en Ciencia de Datos e Inteligencia Artificial · MCDI504 · Sumativa 1 (Fase 1)

## Problema y alcance
Estimar de manera referencial el puntaje promedio SIMCE de Matemática de cuarto básico de establecimientos chilenos a partir de características territoriales, administrativas y socioeconómicas (año 2025), para apoyar la planificación de nuevos establecimientos. Regresión supervisada; **F1 no incluye entrenamiento de modelos**.

- Unidad: establecimiento (RBD), igual ponderación.
- Objetivo: `prom_mate4b_rbd`.
- Predictores base: `cod_reg_rbd`, `cod_depe1`, `cod_rural_rbd`, `cod_grupo`; comuna (`cod_com_rbd`) candidata.
- Base original: 7.143 × 42; cohorte principal: 6.524; sensibilidad: 6.579. Los criterios y limitaciones están documentados.

## Instalación del proyecto

Clona el repositorio y entra en la carpeta del proyecto:

```powershell
git clone https://github.com/felipeandrespalmabarrientos-cpu/MCDI504-Machine-Learning-I-grupo-7.git
cd MCDI504-Machine-Learning-I-grupo-7
```

## Reproducir con el entorno existente (Windows / VS Code)

Desde PowerShell, abre la carpeta raíz del proyecto y ejecuta:

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m ipykernel install --user --name mcdi504-grupo7 --display-name "Python (.venv MCDI504)"
```
No es necesario recrear el venv existente. Python 3.12–3.14 según compatibilidad de dependencias; versiones de la ejecución de referencia en `outputs/tables/ejecucion_f1.json`. El notebook regenera los resultados sin editar raw.

## Contenido de la entrega
| Archivo/ruta | Evidencia |
|---|---|
| [Informe PDF](MCDI504_S1_1_GRUPO7.pdf) | Entregable institucional |
| [Informe editable](MCDI504_S1_1_GRUPO7.docx) | Fuente Word |
| [Notebook F1](notebooks/F1_Definición.ipynb) | Problema, objetivos, diagnóstico, EDA, X/y y flujo KDD |
| `data/raw/` | Archivo fuente ya incorporado |
| `data/processed/simce_f1_cohorte.csv` | Cohorte analítica no codificada |
| `outputs/figures/` y `outputs/tables/` | Evidencias y registro de ejecución |
| [Decisiones](docs/decisiones_tecnicas.md) | Registro y limitaciones |
| [Rúbrica](docs/rubrica_f1.md) | Trazabilidad de los 13 criterios |
| [Hoja de ruta](ROADMAP.md) | Estado F1 y continuidad |

Fuente del CSV: [Agencia de Calidad de la Educación](https://informacionestadistica.agenciaeducacion.cl/#/bases), archivo del grupo `v22025` con fecha 20260622. Se conserva íntegro; confirmar la glosa oficial y condiciones de reutilización antes de fases posteriores. 
