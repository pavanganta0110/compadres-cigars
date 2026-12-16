-- Owner: stock 10 on the new boxes. Show the seven that have the owner's prices (Jet Smoke and Ruff Ryders).
-- The two Chi State of Mind blends get stock 10 too but stay hidden until they have prices. Idempotent.
update products set stock = 10
where sku in ('JETSMOKE-QUEENSCOURT-52X6-20', 'JETSMOKE-6THMAN-60X6-20', 'JETSMOKE-DRAFTPICK-52X5-20', 'JETSMOKE-CHAMPION-60X6-10',
              'RUFFRYDERS-HABANO-50X5-20', 'RUFFRYDERS-CHOCOLATE-50X5-20', 'RUFFRYDERS-CAMEROON-47X7-10',
              'CSM-BAUTIZADO-MADURO-54X6-10', 'CSM-SEGADOR-LIMITED-5');
update products set active = true
where sku in ('JETSMOKE-QUEENSCOURT-52X6-20', 'JETSMOKE-6THMAN-60X6-20', 'JETSMOKE-DRAFTPICK-52X5-20', 'JETSMOKE-CHAMPION-60X6-10',
              'RUFFRYDERS-HABANO-50X5-20', 'RUFFRYDERS-CHOCOLATE-50X5-20', 'RUFFRYDERS-CAMEROON-47X7-10');
