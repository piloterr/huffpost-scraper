// HuffPost Article API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node article.mjs

const params = new URLSearchParams({
  "query": "https://www.huffpost.com/entry/2026-tv-shows-movies-trailers_l_695d5381e4b0b1914ed1ce5b/liveblog_6ace7c52e4b0649434791616",
});

const response = await fetch(`https://api.piloterr.com/v2/huffpost/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
