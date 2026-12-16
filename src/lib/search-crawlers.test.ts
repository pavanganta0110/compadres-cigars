import { describe, expect, it } from "vitest";
import { config } from "@/proxy";
import { GET } from "@/app/product/[...slug]/route";

const gated = (path: string) => new RegExp(`^${config.matcher[0]}$`).test(path);

describe("search engines", () => {
  it("can read robots.txt, the sitemap and old addresses without the age screen", () => {
    for (const p of ["/robots.txt", "/sitemap.xml", "/product/layland-cos-cob-toro"]) expect(gated(p), p).toBe(false);
  });
  it("the store itself is still behind the age screen", () => {
    for (const p of ["/", "/products/some-box", "/brands/sugarhill", "/cart"]) expect(gated(p), p).toBe(true);
  });
  it("old product addresses answer 410 gone", () => {
    expect(GET().status).toBe(410);
  });
});
