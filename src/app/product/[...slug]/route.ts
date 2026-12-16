/** `/product/...` addresses come from an older site on this domain and are still in search results. 410 tells search engines to drop them. */
export function GET() {
  return new Response('This page no longer exists. Visit https://www.lioncigars.com', {
    status: 410,
    headers: { "content-type": "text/plain; charset=utf-8", "x-robots-tag": "noindex" },
  });
}
