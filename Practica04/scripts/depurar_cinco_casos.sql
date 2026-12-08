-- Depuracion exclusiva de respaldo_5casostotalesfinal.sql (18/11/2026 23:31:17).
-- Restaure primero el respaldo en una base de prueba llamada db_test_corregida.
-- Ejecute el archivo completo en MySQL Workbench, en una sola conexion.
-- Conservar una copia del respaldo original. No ejecutar en una base de produccion.
-- Conserva las ordenes 2, 9, 6, 10 y 12 (casos 1 a 5 respectivamente).
-- Se conservan los registros historicos de auditoria; no son simulaciones activas.
-- El caso 2 requiere SEIS pagos: no son duplicados. El reenvio es un segundo envio valido.

USE db_test_corregida;
DELIMITER $$
DROP PROCEDURE IF EXISTS pr04_depurar_cinco_casos$$
CREATE PROCEDURE pr04_depurar_cinco_casos()
BEGIN
  DECLARE n INT DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;
  -- Detenerse si no es el respaldo esperado o ya se ejecuto la depuracion.
  SELECT COUNT(*) INTO n FROM tb_buyer_orders;
  IF n <> 12 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Se esperaban 12 ordenes del respaldo original; no se realizaron cambios';
  END IF;
  SELECT COUNT(*) INTO n FROM tb_payments
   WHERE (order_ID=2 AND provider='SIMULADOR_PR04')
      OR (order_ID=9 AND provider='CREDIT_SIMULATOR')
      OR (order_ID=6 AND provider='EFECTIVO_SIM_PR04')
      OR (order_ID=10 AND provider='EFECTIVO_SIM_PR04')
      OR (order_ID=12 AND provider='CUPON_SIMULATOR');
  IF n <> 10 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Los pagos de los cinco casos no coinciden con el respaldo esperado';
  END IF;
  SELECT COUNT(*) INTO n FROM tb_buyer_orders
   WHERE (ID=1 AND user_ID=16410) OR (ID=3 AND user_ID=21)
      OR (ID=4 AND user_ID=22) OR (ID=5 AND user_ID=23)
      OR (ID=7 AND user_ID=25) OR (ID=8 AND user_ID=2)
      OR (ID=11 AND user_ID=5);
  IF n <> 7 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Las ordenes a depurar no coinciden con el respaldo esperado';
  END IF;

  DELETE ci FROM tbd_cancellation_items ci
    JOIN tb_order_cancellations c ON c.cancellation_ID=ci.cancellation_id
    WHERE c.order_ID IN (1,3,4,5,7,8,11);
  DELETE r FROM tb_refunds r JOIN tb_payments p ON p.ID=r.payment_ID
    WHERE p.order_ID IN (1,3,4,5,7,8,11);
  DELETE FROM tb_order_cancellations WHERE order_ID IN (1,3,4,5,7,8,11);
  DELETE t FROM tb_payment_transactions t JOIN tb_payments p ON p.ID=t.payment_ID
    WHERE p.order_ID IN (1,3,4,5,7,8,11);
  DELETE FROM tb_payments WHERE order_ID IN (1,3,4,5,7,8,11);
  DELETE s FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID
    WHERE so.order_ID IN (1,3,4,5,7,8,11);
  DELETE oi FROM tbd_order_items oi JOIN tb_seller_orders so ON so.ID=oi.seller_order_ID
    WHERE so.order_ID IN (1,3,4,5,7,8,11);
  DELETE FROM tb_seller_orders WHERE order_ID IN (1,3,4,5,7,8,11);
  DELETE FROM tb_buyer_orders WHERE ID IN (1,3,4,5,7,8,11);

  -- Carritos de ejecuciones eliminadas y cinco intentos que no generaron orden.
  DELETE FROM tb_carts WHERE ID IN (1,3,4,5,6,7,8,9,10,12,13,16)
    AND user_ID IN (16410,16,17,18,19,20,21,22,23,25,2,5);
  -- Metodos simulados de esos intentos; los metodos de los casos 1 a 5 se conservan.
  DELETE FROM tbd_user_payment_methods WHERE ID IN (1,3,4,5,6,7,9,10,13)
    AND provider IN ('SIMULADOR_PR04','SPIN_SIMULATOR','SPEI_SIMULATOR','CUPON_SIMULATOR');

  SELECT COUNT(*) INTO n FROM tb_buyer_orders WHERE ID IN (2,6,9,10,12);
  IF n <> 5 OR (SELECT COUNT(*) FROM tb_buyer_orders) <> 5 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La validacion de las cinco ordenes fallo; cambios revertidos';
  END IF;
  COMMIT;
  SELECT 'Depuracion terminada' AS resultado;
END$$
DELIMITER ;
CALL pr04_depurar_cinco_casos();
DROP PROCEDURE pr04_depurar_cinco_casos;

-- Resumen de comprobacion: debe mostrar las cinco ordenes indicadas arriba.
SELECT bo.ID AS orden, bo.user_ID, bo.status_string, COUNT(DISTINCT p.ID) AS pagos,
       GROUP_CONCAT(DISTINCT p.provider ORDER BY p.provider) AS proveedores_pago
FROM tb_buyer_orders bo LEFT JOIN tb_payments p ON p.order_ID=bo.ID
GROUP BY bo.ID,bo.user_ID,bo.status_string ORDER BY bo.ID;
SELECT ID,user_ID,provider,label,last_four FROM tbd_user_payment_methods ORDER BY ID;
