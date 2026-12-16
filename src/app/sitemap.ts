import type { MetadataRoute } from "next";
import { getBrands, getProducts } from "@/lib/catalog";

export const dynamic = "force-dynamic";

const SITE = "https://www.lioncigars.com";

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const [brands, products] = await Promise.all([getBrands(), getProducts()]);
  return [
    { url: SITE },
    ...brands.map((b) => ({ url: `${SITE}/brands/${b.slug}` })),
    ...products.map((p) => ({ url: `${SITE}/products/${p.slug}` })),
  ];
}
