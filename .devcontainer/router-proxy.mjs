import http from "node:http";

const ALLOWED = new Map([
  ["/v1/chat/completions", "POST"],
  ["/v1/models", "GET"]
]);

const server = http.createServer(async (req, res) => {
  const pathname = new URL(req.url || "/", "http://localhost").pathname;
  const expectedMethod = ALLOWED.get(pathname);

  if (!expectedMethod) {
    res.writeHead(404, { "content-type": "application/json" });
    res.end(JSON.stringify({ error: "Not found" }));
    return;
  }
  if (req.method !== expectedMethod) {
    res.writeHead(405, { allow: expectedMethod, "content-type": "application/json" });
    res.end(JSON.stringify({ error: "Method not allowed" }));
    return;
  }

  const authorization = req.headers.authorization;
  if (!authorization || !authorization.startsWith("Bearer ")) {
    res.writeHead(401, { "content-type": "application/json", "www-authenticate": "Bearer" });
    res.end(JSON.stringify({ error: "API key required" }));
    return;
  }

  try {
    const headers = { authorization };
    let body;
    if (req.method === "POST") {
      const chunks = [];
      let size = 0;
      for await (const chunk of req) {
        size += chunk.length;
        if (size > 1024 * 1024) {
          res.writeHead(413, { "content-type": "application/json" });
          res.end(JSON.stringify({ error: "Request too large" }));
          return;
        }
        chunks.push(chunk);
      }
      body = Buffer.concat(chunks);
      headers["content-type"] = req.headers["content-type"] || "application/json";
    }

    const upstream = await fetch("http://127.0.0.1:20128" + pathname, {
      method: req.method,
      headers,
      body
    });
    const responseBody = Buffer.from(await upstream.arrayBuffer());
    res.writeHead(upstream.status, {
      "content-type": upstream.headers.get("content-type") || "application/json",
      "cache-control": "no-store"
    });
    res.end(responseBody);
  } catch {
    if (!res.headersSent) {
      res.writeHead(502, { "content-type": "application/json" });
      res.end(JSON.stringify({ error: "9Router is not responding. Make sure it is running in Codespaces." }));
    }
  }
});

server.listen(20129, "0.0.0.0", () => {
  console.log("9Router API-only relay listening on port 20129.");
  console.log("Only authenticated /v1/chat/completions and /v1/models requests are forwarded.");
});
