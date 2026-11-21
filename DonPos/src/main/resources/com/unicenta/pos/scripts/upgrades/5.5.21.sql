ALTER TABLE products_lots DROP FOREIGN KEY product_lot_fk;
ALTER TABLE products_lots ADD CONSTRAINT product_lot_fk FOREIGN KEY (product) REFERENCES products(id) ON DELETE CASCADE ON UPDATE RESTRICT;

UPDATE applications SET version = $APP_VERSION{} WHERE id = $APP_ID{};
COMMIT;