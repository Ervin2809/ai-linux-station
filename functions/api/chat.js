export async function onRequestPost(context) {
  const { request, env } = context;
  const origin = request.headers.get("Origin");
  if (origin && origin !== new URL(request.url).origin) {
    return json({ error: "Origin not allowed." }, 403);
  }

  if (!env.APP_PASSWORD || !env.ROUTER_API_KEY || !env.ROUTER_BASE_URL) {
    return json({ error: "Server belum dikonfigurasi. Admin perlu mengisi APP_PASSWORD, ROUTER_API_KEY, dan ROUTER_BASE_URL di Cloudflare Pages Settings." }, 503);
  }

  const authorization = request.headers.get("Authorization") || "";
  if (!safeEqual(authorization, "Bearer " + env.APP_PASSWORD)) {
    return json({ error: "Password akses tidak benar." }, 401);
  }

  let payload;
  try {
    payload = await request.json();
  } catch {
    return json({ error: "Format permintaan tidak valid." }, 400);
  }

  const model = typeof payload.model === "string" ? payload.model.slice(0, 160) : "";
  const messages = Array.isArray(payload.messages) ? payload.messages.slice(-30) : [];
  if (!model || !messages.length || messages.some(m =>
    !m || !["user", "assistant", "system"].includes(m.role) ||
    typeof m.content !== "string" || m.content.length > 12000
  )) {
    return json({ error: "Model atau isi pesan tidak valid." }, 400);
  }

  let base;
  try {
    base = new URL(env.ROUTER_BASE_URL);
    if (base.protocol !== "https:" || !base.pathname.replace(/\/$/, "").endsWith("/v1")) {
      throw new Error("invalid");
    }
  } catch {
    return json({ error: "ROUTER_BASE_URL harus berupa URL HTTPS yang berakhir dengan /v1." }, 500);
  }

  try {
    const upstream = await fetch(base.origin + base.pathname.replace(/\/$/, "") + "/chat/completions", {
      method: "POST",
      headers: {
        "Authorization": "Bearer " + env.ROUTER_API_KEY,
        "Content-Type": "application/json"
      },
      body: JSON.stringify({ model, messages, stream: false })
    });
    const text = await upstream.text();
    if (upstream.status === 401 || upstream.status === 403) {
      return json({ error: "9Router menolak API key. Periksa ROUTER_API_KEY di Cloudflare Pages." }, 502);
    }
    return new Response(text, {
      status: upstream.status,
      headers: {
        "Content-Type": upstream.headers.get("Content-Type") || "application/json",
        "Cache-Control": "no-store"
      }
    });
  } catch {
    return json({ error: "Tidak bisa menghubungi 9Router. Pastikan Codespaces aktif dan port API relay bisa dijangkau." }, 502);
  }
}

function safeEqual(a, b) {
  if (a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

function json(value, status) {
  return new Response(JSON.stringify(value), {
    status,
    headers: { "Content-Type": "application/json", "Cache-Control": "no-store" }
  });
}
