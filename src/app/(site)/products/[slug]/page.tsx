import { BRAND_TILES } from "@/lib/brandTiles";
import { ProductGallery } from "@/components/ProductGallery";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getProduct, getVariants, specRows } from "@/lib/catalog";
import { FlavorSelect } from "@/components/FlavorSelect";
import { formatUsd } from "@/lib/domain/money";
import { addToCartAction } from "@/app/(site)/cart/actions";
import { StrengthMeter } from "@/components/StrengthMeter";
import { LEGAL_FACTS } from "@/lib/legal-content";

export async function generateMetadata({ params }: { params: Promise<{ slug: string }> }) {
  const p = await getProduct((await params).slug);
  return { title: p?.name ?? "Not found", description: p?.short_description ?? undefined };
}

export default async function ProductPage({ params }: { params: Promise<{ slug: string }> }) {
  const product = await getProduct((await params).slug);
  if (!product) notFound();
  const variants = product.variant_group ? await getVariants(product.variant_group) : [];
  const images = (product.images.length ? product.images : variants.find((v) => v.images.length)?.images ?? []).map((im) => ({ path: im.path, alt: im.alt }));
  // No photo yet: show the brand's logo instead of an empty gallery, unless the gallery should say "Photo coming soon".
  const brandMark = BRAND_TILES[product.brand.slug];
  if (!images.length && brandMark && !brandMark.noPhotoText) images.push({ path: brandMark.mark, alt: `${product.brand.name} logo` });
  return (
    <main id="main" className="section product">
      <ProductGallery images={images} />
      <div className="product-info">
        <p className="eyebrow"><Link href={`/brands/${product.brand.slug}`}>{product.brand.name}</Link></p>
        <h1>{product.variant_group ?? product.name}</h1>
        <p className="price price-lg">{formatUsd(product.price_cents)}</p>
        {product.placeholder_price && <p className="fine" role="note">Placeholder price, pending owner approval.</p>}
        {variants.length > 1 && (
          <FlavorSelect current={product.slug} options={variants.map((v) => ({ slug: v.slug, label: v.variant_label ?? v.name, soldOut: v.stock <= 0 }))} />
        )}
        <StrengthMeter strength={product.strength} />
        <p>{product.description}</p>
        {product.stock > 0 ? (
          <form action={addToCartAction}>
            <input type="hidden" name="productId" value={product.id} />
            <button className="btn" type="submit">Add to Cart</button>
          </form>
        ) : (
          <button className="btn" type="button" disabled aria-disabled="true">Sold out</button>
        )}
        <ul className="assure" aria-label="Delivery and returns">
          <li>Sold by the box. You must be 21 or older.</li>
          <li>Ships by FedEx with an adult signature (21+, valid photo ID).</li>
          <li>We aim to ship within {LEGAL_FACTS.shipTargetBusinessDays} business day of an approved order.</li>
          <li>Something wrong? Report it within {LEGAL_FACTS.reportWindowDays} days. <Link href="/legal/returns">Returns Policy</Link></li>
        </ul>
        <h2>Specifications</h2>
        <dl className="specs">
          {specRows(product).map(([k, v]) => (<div key={k}><dt>{k}</dt><dd>{v}</dd></div>))}
        </dl>
      </div>
    </main>
  );
}
