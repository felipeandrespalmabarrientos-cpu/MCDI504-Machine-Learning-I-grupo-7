# Registro de decisiones técnicas

| Decisión inicial | Justificación | Estado |
|---|---|---|
| Partir del CSV original | Preservar información y trazabilidad del proceso KDD | Propuesta |
| Mantener raw separado de processed | No modificar la fuente | Implementado en estructura |
| Registrar SHA-256 y dimensiones | Identificar la versión exacta de los datos | Implementado en notebook |
| No imputar ni eliminar filas todavía | Las decisiones dependen del objetivo y del diseño de validación | Implementado en notebook |
| No fijar variable objetivo | Pendiente acuerdo del grupo y diccionario | Pendiente |
| No entrenar modelos en F1 inicial | Delimitar esta base al diagnóstico y definición | Implementado |

## Procedencia
- Fuente original y versión: pendientes de verificar con el archivo y su documentación.
- Repositorio anterior: https://github.com/jorge170102/f1_s01_evaluacion_entregable_grupo7
- Ruta del CSV: `data/raw/simce4b2025_rbd_final.csv`.
- El código anterior no estuvo disponible para inspección; el cargador de esta base se escribió nuevamente.
