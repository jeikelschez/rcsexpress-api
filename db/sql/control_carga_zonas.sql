-- Control de Carga: zonas prefijadas (opcional) y marca "fuera de ruta".
--
-- control_carga.zonas: ids de zonas (tabla zonas) separados por coma, las que
--   lleva el camión. NULL = sin zonas prefijadas (el escaneo no se limita).
-- control_carga_bultos.fuera_ruta: 1 si el bulto va a una zona que no está
--   entre las prefijadas. El bulto se registra igual; solo queda marcado.
--
-- Solo agrega columnas: no cambia datos existentes. Se puede correr con la
-- app en uso.

ALTER TABLE `control_carga`
  ADD COLUMN `zonas` VARCHAR(1000) NULL AFTER `observacion`;

ALTER TABLE `control_carga_bultos`
  ADD COLUMN `fuera_ruta` TINYINT(1) NOT NULL DEFAULT 0 AFTER `estado_bulto`;

-- Para revertir:
-- ALTER TABLE `control_carga_bultos` DROP COLUMN `fuera_ruta`;
-- ALTER TABLE `control_carga` DROP COLUMN `zonas`;
