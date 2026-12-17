# Registro de decisiones técnicas — Fase 1

**Caso:** estimación referencial del puntaje SIMCE Matemática 4.º básico 2025 por establecimiento. **Enfoque:** regresión supervisada. Ningún modelo se entrena en F1.

| Decisión | Justificación y evidencia | Estado |
|---|---|---|
| Conservar CSV raw y registrar SHA-256, versión, fecha, grado y año | Reproducibilidad; notebook §2–3, outputs/tables/ejecucion_f1.json | Implementada |
| Unidad RBD, igual peso por establecimiento | Objetivo institucional, no individual; 7.143 RBD únicos y cero duplicados exactos | Implementada |
| Target prom_mate4b_rbd | Puntaje cuantitativo; predicción en puntos | Implementada |
| Excluir noaplica distinto de 0, puntaje ausente/no numérico y marca matemática presente, en orden | 114 + 450 + 55 excluidos; cohorte conservadora 6.524. No se atribuye significado oficial específico a marcas no verificadas | Implementada como criterio provisional |
| Sensibilidad: preservar resultados numéricos con noaplica=0, incluyendo marcados | 6.579 observaciones; permite revisar impacto de la regla conservadora | Implementada |
| Predictores base: región, dependencia administrativa, ruralidad y GSE | Disponibilidad potencial antes de la evaluación; GSE hipotético para establecimiento nuevo; no inferir causalidad | Implementada |
| Comuna como alternativa | 343 códigos y categorías pequeñas; evaluar aporte sin duplicar señales geográficas y riesgo de extrapolación | Candidata |
| Excluir RBD como feature, nombre, otros resultados, diferencias, niveles, cobertura y marcas | No son disponibles antes de evaluación, identifican colegios o derivan de resultados; RBD solo trazabilidad | Implementada |
| Tipología categórica; sin Pearson sobre códigos nominales | One-hot declarado con manejo de categorías desconocidas; no se ajusta en F1 | Implementada |
| No imputar target ni transformar globalmente | Evita etiquetas artificiales y fuga de información; datos para entrenamiento posterior sin codificación aprendida | Implementada |
| Validación posterior | Baseline de media de entrenamiento, 80/20 semilla 42, CV en entrenamiento; alternativa por grupos de comuna; MAE/RMSE en puntos, R² complementario; error por contexto | Propuesta F2–F4 |
| Reemplazar anexos IrisFlow y sincronizar informe, notebook, README y figuras | Informe final, índice y referencias; salidas verificables | Implementada |

## Procedencia y trazabilidad
- Agencia de Calidad de la Educación, [bases SIMCE](https://informacionestadistica.agenciaeducacion.cl/#/bases); archivo que el grupo incorporó desde el proyecto previo.
- Archivo exacto: `data/raw/simce4b2025_rbd_final.csv`, versión observada `v22025`, fecha `20260622`, año 2025 y grado 4b.
- SHA-256: `abceb8147e9fcbff0289891c2b9c6149fef8cd27f68953dc6f7c178efe3bcecd`.
- Diccionario operativo de 42 campos: `outputs/tables/diccionario_perfil_42.csv`. No se tuvo la glosa oficial original; antes de F2 confirmar códigos de dependencia/ruralidad/GSE y marcas, así como condiciones de uso y nueva descarga si corresponde.
- Historial: `60e758d` infraestructura/carga; `a7a9a61` definición del grupo. F1 actual conserva la pregunta y objetivos de dicho informe; completa selección, evidencia, comparación y metodología.

## Archivos de evidencia
- Notebook: `notebooks/F1_Definición.ipynb` (9 celdas de código, resultados persistidos).
- `data/processed/simce_f1_cohorte.csv`: RBD, cuatro predictores base, comuna candidata y target. No usar RBD como feature.
- `outputs/tables/`: perfil, contabilización de cohorte, resumen del objetivo, resumen por categoría y ejecución.
- `outputs/figures/`: exploración y diagrama KDD.
- Informe técnico Word y PDF en raíz; matriz de rúbrica en `docs/rubrica_f1.md`.

## Límites
La base es transversal y no permite una predicción temporal validada. La selección podría sobre/subrepresentar ciertos contextos; no extrapolar a combinaciones no observadas o a establecimientos nuevos sin datos contextuales confiables. La evidencia describe patrones, no causalidad o precisión predictiva.
