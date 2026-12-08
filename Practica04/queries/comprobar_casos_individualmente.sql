-- Consultas de solo lectura para el respaldo depurado.
-- En Workbench selecciona y ejecuta cada bloque por separado.
USE db_test_corregida;

-- CASO 1: orden 2. Debe tener cinco productos, pago unico con tarjeta y entrega.
SET @orden = 2;
SELECT * FROM tb_buyer_orders WHERE ID=@orden;
SELECT c.ID AS carrito,c.status,ci.product_offer_ID,p.name,ci.quantity
FROM tb_buyer_orders b JOIN tb_carts c ON c.user_ID=b.user_ID
JOIN tbd_cart_items ci ON ci.cart_ID=c.ID
JOIN tbd_users_offer_products o ON o.product_offer_ID=ci.product_offer_ID
JOIN tb_products p ON p.ID=o.product_ID WHERE b.ID=@orden ORDER BY ci.product_offer_ID;
SELECT p.ID,p.payment_method,p.provider,p.payment_status,p.amount,m.label,m.last_four,
       t.event_type,t.remarks FROM tb_payments p
LEFT JOIN tbd_user_payment_methods m ON m.ID=p.user_payment_method_ID
LEFT JOIN tb_payment_transactions t ON t.payment_ID=p.ID WHERE p.order_ID=@orden;
SELECT s.*,a.address_label FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID
LEFT JOIN tb_user_addresses a ON a.ID=s.delivery_address_ID WHERE so.order_ID=@orden;

-- CASO 2: orden 9. Diez productos, seis pagos, cinco autorizados, uno rechazado,
-- domicilio de trabajo, reclamacion y dos envios (original y reposicion).
SET @orden = 9;
SELECT * FROM tb_buyer_orders WHERE ID=@orden;
SELECT c.ID AS carrito,ci.product_offer_ID,p.name,ci.quantity FROM tb_buyer_orders b
JOIN tb_carts c ON c.user_ID=b.user_ID JOIN tbd_cart_items ci ON ci.cart_ID=c.ID
JOIN tbd_users_offer_products o ON o.product_offer_ID=ci.product_offer_ID
JOIN tb_products p ON p.ID=o.product_ID WHERE b.ID=@orden ORDER BY ci.product_offer_ID;
SELECT p.ID,p.amount,p.payment_status,m.label,m.last_four,t.event_type,t.remarks
FROM tb_payments p LEFT JOIN tbd_user_payment_methods m ON m.ID=p.user_payment_method_ID
LEFT JOIN tb_payment_transactions t ON t.payment_ID=p.ID WHERE p.order_ID=@orden ORDER BY p.ID,t.ID;
SELECT * FROM tb_returns WHERE order_ID=@orden;
SELECT s.*,a.address_label FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID
LEFT JOIN tb_user_addresses a ON a.ID=s.delivery_address_ID WHERE so.order_ID=@orden;

-- CASO 3: orden 6. Tres productos originales en el carrito, pago en efectivo,
-- metodo Spin, cancelacion y reembolso parcial, y entrega.
SET @orden = 6;
SELECT * FROM tb_buyer_orders WHERE ID=@orden;
SELECT c.ID AS carrito,ci.product_offer_ID,p.name,ci.quantity FROM tb_buyer_orders b
JOIN tb_carts c ON c.user_ID=b.user_ID JOIN tbd_cart_items ci ON ci.cart_ID=c.ID
JOIN tbd_users_offer_products o ON o.product_offer_ID=ci.product_offer_ID
JOIN tb_products p ON p.ID=o.product_ID WHERE b.ID=@orden ORDER BY ci.product_offer_ID;
SELECT p.ID,p.amount,p.payment_method,p.payment_status,m.label,m.last_four
FROM tb_payments p LEFT JOIN tbd_user_payment_methods m ON m.ID=p.user_payment_method_ID WHERE p.order_ID=@orden;
SELECT c.*,ci.order_item_id,ci.quantity AS cantidad_cancelada,r.amount AS reembolso,r.refund_status
FROM tb_order_cancellations c LEFT JOIN tbd_cancellation_items ci ON ci.cancellation_id=c.cancellation_ID
LEFT JOIN tb_refunds r ON r.cancellation_ID=c.cancellation_ID WHERE c.order_ID=@orden;
SELECT s.*,a.address_label FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID
LEFT JOIN tb_user_addresses a ON a.ID=s.delivery_address_ID WHERE so.order_ID=@orden;

-- CASO 4: orden 10. Tres productos del mismo vendedor, SPEI registrado,
-- pago en efectivo y seguimiento de recoleccion tras intento fallido.
SET @orden = 10;
SELECT * FROM tb_buyer_orders WHERE ID=@orden;
SELECT so.seller_ID,oi.product_offer_ID,oi.product_name,oi.quantity
FROM tb_seller_orders so JOIN tbd_order_items oi ON oi.seller_order_ID=so.ID WHERE so.order_ID=@orden;
SELECT p.ID,p.amount,p.payment_method,p.payment_status,m.label,m.last_four
FROM tb_payments p LEFT JOIN tbd_user_payment_methods m ON m.ID=p.user_payment_method_ID WHERE p.order_ID=@orden;
SELECT s.*,a.address_label FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID
LEFT JOIN tb_user_addresses a ON a.ID=s.delivery_address_ID WHERE so.order_ID=@orden;

-- CASO 5: orden 12. Un producto, orden cancelada, pago anulado y cupon activo.
SET @orden = 12;
SELECT * FROM tb_buyer_orders WHERE ID=@orden;
SELECT so.seller_ID,so.fulfillment_status,oi.product_offer_ID,oi.product_name,oi.quantity
FROM tb_seller_orders so JOIN tbd_order_items oi ON oi.seller_order_ID=so.ID WHERE so.order_ID=@orden;
SELECT p.ID,p.payment_status,m.label,m.status AS cupon_activo,t.event_type,t.remarks
FROM tb_payments p LEFT JOIN tbd_user_payment_methods m ON m.ID=p.user_payment_method_ID
LEFT JOIN tb_payment_transactions t ON t.payment_ID=p.ID WHERE p.order_ID=@orden;
SELECT a.* FROM tb_buyer_orders b JOIN tb_user_addresses a ON a.user_ID=b.user_ID WHERE b.ID=@orden;
SELECT s.* FROM tb_shipments s JOIN tb_seller_orders so ON so.ID=s.seller_order_ID WHERE so.order_ID=@orden;
