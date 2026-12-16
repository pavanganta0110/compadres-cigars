-- New brands from the owner's Dec 15 photos: Ruff Ryders Cigars and Chi State of Mind Cigars; first Jet Smoke product (Queens Court).
-- Everything is created INACTIVE (hidden from the shop) with stock 0 until the owner gives counts. Ruff Ryders prices are the owner's handwritten ecommerce prices from the price sheet;
-- Jet Smoke prices are also the owner's handwritten ecommerce prices; Chi State of Mind prices are still $0 placeholders. Blend facts come only from the boxes in the photos and the price sheet. Idempotent.
insert into brands (slug, name, tagline, short_description, story, logo_path, hero_path, accent_color, template, display_order)
select 'ruff-ryders-cigars', 'Ruff Ryders Cigars', 'Estd. 1988',
  'Ruff Ryders cigars: Habano and Chocolate robustos, and a Cameroon lancero.',
  E'Ruff Ryders started in 1988, when siblings Joaquin “Waah”, Darrin “Dee” and Chivon Dean set out to build a company from Yonkers, New York. It grew into one of hip-hop’s defining labels and crews, home to DMX, Eve, The LOX (Jadakiss, Sheek Louch and Styles P), Drag-On and producer Swizz Beatz, and it became a lifestyle brand known for its silver “R” and its motorcycle culture.\n\nThis cigar line carries that name on its band: two 50 x 5 robustos, Habano and Chocolate, in boxes of 20, and a 47 x 7 Cameroon lancero in a box of 10. Every lid wears the Ruff Ryders “R”.',
  '/images/ruff-ryders-logo.jpg', '/images/ruff-ryders-habano-box.jpg', '#c8372d', 'default', 60
where not exists (select 1 from brands where slug = 'ruff-ryders-cigars');

insert into brands (slug, name, tagline, short_description, story, logo_path, hero_path, accent_color, template, display_order)
select 'chi-state-of-mind-cigars', 'Chi State of Mind Cigars', 'Bautizado en Fuego',
  'Boutique Nicaraguan puros from Chicago: Bautizado en Fuego and El Segador de Fuego.',
  E'Chi State of Mind Cigars, known as CSM Cigars, is a premium boutique cigar company founded in 2023 by Rob “Zilla” Rodriguez of Chicago. It is built around one signature line, Bautizado en Fuego, “baptized in fire”: a Puro Nica with a maduro wrapper, Condega binder and Condega and Pueblo Nuevo filler, rolled in Estelí, Nicaragua. It is medium to full in strength, with notes of chocolate, pepper, nuts, leather and earth.\n\nBeside it sits El Segador de Fuego, “the reaper of fire”, a limited edition with a Habano Nicaragua wrapper, a Jalapa binder, and Pueblo Nuevo and Estelí filler, with notes of cream, vanilla, white chocolate and white pepper. The brand also sells its own ashtrays, torches and apparel.',
  null, '/images/chi-bautizado-box.jpg', '#d6ad68', 'default', 70
where not exists (select 1 from brands where slug = 'chi-state-of-mind-cigars');

insert into products (brand_id, slug, sku, name, short_description, description, price_cents, stock, box_quantity, vitola, length_in, ring_gauge, country_of_origin, strength, wrapper, binder, filler, flavor_profile, placeholder_price, active)
select * from (values
((select id from brands where slug='jet-smoke-cigars'), 'queens-court-toro-box-of-20', 'JETSMOKE-QUEENSCOURT-52X6-20', 'Queens Court Toro — Box of 20', 'Toro, 52 x 6, Cameroon. Box of 20.', E'Inspired by Jason “The Jet” Terry. Sweet-tipped elegance with notes of vanilla and honey. Sold by the box only.', 27999, 0, 20, 'Toro', 6, 52, null, null, 'Cameroon', null, null, 'Vanilla, honey', false, false),
((select id from brands where slug='jet-smoke-cigars'), '6th-man-torpedo-box-of-20', 'JETSMOKE-6THMAN-60X6-20', '6th Man Torpedo — Box of 20', 'Torpedo, 60 x 6, Habano. Box of 20.', 'A reliable, balanced Habano with clutch flavor. Sold by the box only.', 27999, 0, 20, 'Torpedo', 6, 60, null, null, 'Habano', null, null, null, false, false),
((select id from brands where slug='jet-smoke-cigars'), 'draft-pick-robusto-box-of-20', 'JETSMOKE-DRAFTPICK-52X5-20', 'Draft Pick Robusto — Box of 20', 'Robusto, 52 x 5, Connecticut. Box of 20.', 'A smooth, classic Connecticut. Sold by the box only.', 26999, 0, 20, 'Robusto', 5, 52, null, null, 'Connecticut', null, null, null, false, false),
((select id from brands where slug='jet-smoke-cigars'), 'champion-box-press-box-of-10', 'JETSMOKE-CHAMPION-60X6-10', 'Champion Box Press — Box of 10', 'Box press, 60 x 6, Corojo. Box of 10.', 'Sold by the box only.', 16999, 0, 10, 'Box Press', 6, 60, null, null, 'Corojo', null, null, null, false, false),
((select id from brands where slug='ruff-ryders-cigars'), 'ruff-ryders-habano-robusto-box-of-20', 'RUFFRYDERS-HABANO-50X5-20', 'Ruff Ryders Habano Robusto — Box of 20', 'Robusto, 50 x 5, Habano. Box of 20.', 'Sold by the box only.', 29999, 0, 20, 'Robusto', 5, 50, null, null, 'Habano', null, null, null, false, false),
((select id from brands where slug='ruff-ryders-cigars'), 'ruff-ryders-chocolate-robusto-box-of-20', 'RUFFRYDERS-CHOCOLATE-50X5-20', 'Ruff Ryders Chocolate Robusto — Box of 20', 'Robusto, 50 x 5, Chocolate. Box of 20.', 'Sold by the box only.', 29999, 0, 20, 'Robusto', 5, 50, null, null, 'Chocolate', null, null, null, false, false),
((select id from brands where slug='ruff-ryders-cigars'), 'ruff-ryders-cameroon-lancero-box-of-10', 'RUFFRYDERS-CAMEROON-47X7-10', 'Ruff Ryders Cameroon Lancero — Box of 10', 'Lancero, 47 x 7, Cameroon. Box of 10.', 'Sold by the box only.', 16999, 0, 10, 'Lancero', 7, 47, null, null, 'Cameroon', null, null, null, false, false),
((select id from brands where slug='chi-state-of-mind-cigars'), 'bautizado-en-fuego-maduro-box-of-10', 'CSM-BAUTIZADO-MADURO-54X6-10', 'Bautizado en Fuego Maduro — Box of 10', 'Toro, 6 x 54. Puro Nica, medium to full.', E'Maduro wrapper, Condega binder, Condega and Pueblo Nuevo filler, made in Estelí, Nicaragua. Notes of chocolate, pepper, nuts, leather and earth. Sold by the box only.', 0, 0, 10, 'Toro', 6, 54, 'Nicaragua', 'medium-full', 'Maduro', 'Condega', 'Condega and Pueblo Nuevo', 'Chocolate, pepper, nuts, leather, earth', true, false),
((select id from brands where slug='chi-state-of-mind-cigars'), 'el-segador-de-fuego-limited-edition-box-of-5', 'CSM-SEGADOR-LIMITED-5', 'El Segador de Fuego Limited Edition — Box of 5', 'Limited edition, Habano Nicaragua wrapper, medium to full.', E'Habano Nicaragua wrapper, Jalapa binder, Pueblo Nuevo and Estelí filler, made in Estelí, Nicaragua. Notes of earth, cream, vanilla, white chocolate and white pepper. Limited edition. Sold by the box only.', 0, 0, 5, null, null, null, 'Nicaragua', 'medium-full', 'Habano Nicaragua', 'Jalapa', 'Pueblo Nuevo and Estelí', 'Earth, cream, vanilla, white chocolate, white pepper', true, false)
) as v(brand_id, slug, sku, name, short_description, description, price_cents, stock, box_quantity, vitola, length_in, ring_gauge, country_of_origin, strength, wrapper, binder, filler, flavor_profile, placeholder_price, active)
where v.brand_id is not null and not exists (select 1 from products p where p.sku = v.sku);

insert into product_images (product_id, path, alt, position)
select p.id, i.path, i.alt, i.position
from (values
  ('JETSMOKE-QUEENSCOURT-52X6-20', '/images/jetsmoke-queens-court-box.jpg', 'Open box of twenty Jet Smoke Queens Court toros, lid inspired by Jason “The Jet” Terry', 0),
  ('RUFFRYDERS-HABANO-50X5-20', '/images/ruff-ryders-habano-box.jpg', 'Open box of twenty Ruff Ryders Habano cigars', 0),
  ('RUFFRYDERS-HABANO-50X5-20', '/images/ruff-ryders-habano-cigar.jpg', 'A single Ruff Ryders Habano cigar', 1),
  ('RUFFRYDERS-CHOCOLATE-50X5-20', '/images/ruff-ryders-chocolate-box.jpg', 'Open box of twenty Ruff Ryders Chocolate cigars', 0),
  ('RUFFRYDERS-CHOCOLATE-50X5-20', '/images/ruff-ryders-chocolate-cigar.jpg', 'A single Ruff Ryders Chocolate cigar', 1),
  ('RUFFRYDERS-CAMEROON-47X7-10', '/images/ruff-ryders-cameroon-cigar.jpg', 'A single Ruff Ryders Cameroon cigar', 0),
  ('CSM-BAUTIZADO-MADURO-54X6-10', '/images/chi-bautizado-box.jpg', 'Open box of ten Bautizado en Fuego Maduro cigars', 0),
  ('CSM-BAUTIZADO-MADURO-54X6-10', '/images/chi-bautizado-cigar.jpg', 'A single Bautizado en Fuego Maduro cigar', 1),
  ('CSM-SEGADOR-LIMITED-5', '/images/chi-segador-box.jpg', 'Open box of five El Segador de Fuego limited edition cigars', 0),
  ('CSM-SEGADOR-LIMITED-5', '/images/chi-segador-cigar.jpg', 'A single El Segador de Fuego cigar', 1)
) as i(sku, path, alt, position)
join products p on p.sku = i.sku
where not exists (select 1 from product_images x where x.product_id = p.id and x.path = i.path);

-- Jet Smoke text: the blends now have sizes and prices (still hidden until stock is set).
update brands set short_description = 'Premium cigars led by former NBA champion Jason “The Jet” Terry and Cyrus Rodgers: Queens Court, 6th Man, Draft Pick and Champion.'
where slug = 'jet-smoke-cigars' and short_description like '%coming soon%';

-- Extra Rapper's Delight pictures on the existing Sugarhill box.
insert into product_images (product_id, path, alt, position)
select p.id, i.path, i.alt, i.position
from (values
  ('/images/sugarhill-rappers-delight-box.jpg', 'Open box of ten Rapper’s Delight cigars with the blue vinyl-record band', 5),
  ('/images/sugarhill-rappers-delight-cigar.jpg', 'A single Rapper’s Delight cigar with the blue vinyl-record band', 6)
) as i(path, alt, position)
join products p on p.sku = 'SUGARHILL-RD-10'
where not exists (select 1 from product_images x where x.product_id = p.id and x.path = i.path);
