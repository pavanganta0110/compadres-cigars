-- Chi State of Mind price sheet: three blends, all boxes of 10, $134.99 (owner's handwritten ecommerce price). Stock 10. Idempotent.
update products set price_cents = 13499, stock = 10, box_quantity = 10, placeholder_price = false, active = true
where sku = 'CSM-BAUTIZADO-MADURO-54X6-10';

-- The sheet lists El Segador de Fuego as a box of 10 (the SKU is kept so earlier scripts stay safe to re-run).
update products set price_cents = 13499, stock = 10, box_quantity = 10, placeholder_price = false, active = true,
  name = 'El Segador de Fuego Limited Edition — Box of 10',
  slug = 'el-segador-de-fuego-limited-edition-box-of-10',
  short_description = 'Limited edition Lancero, 7 x 38, Habano wrapper. Box of 10.'
where sku = 'CSM-SEGADOR-LIMITED-5';

insert into products (brand_id, slug, sku, name, short_description, description, price_cents, stock, box_quantity, vitola, length_in, ring_gauge, country_of_origin, wrapper, placeholder_price, active)
select (select id from brands where slug = 'chi-state-of-mind-cigars'), 'fuego-y-ceniza-box-of-10', 'CSM-FUEGOCENIZA-54X6-10',
  'Fuego y Ceniza — Box of 10', 'Toro, 6 x 54, Connecticut. Box of 10.',
  'A smooth, refined balance of richness and nuance, crafted to celebrate the quiet camaraderie of a great smoke. Sold by the box only.',
  13499, 10, 10, 'Toro', 6, 54, 'Nicaragua', 'Connecticut', false, true
where not exists (select 1 from products where sku = 'CSM-FUEGOCENIZA-54X6-10');
