export async function onRequestPost(context) {
  const { request, env } = context;
  const origin = request.headers.get("Origin");
  if (origin && origin !== new URL(request.url).origin) {
    return json({ error: "Origin not allowed." }, 403);
  }

  if (!env.APP_PASSWORD) {
    return json({ error: "Password akses belum dikonfigurasi di Cloudflare Pages Production." }, 503);
  }

  let payload;
  try {
    payload = await request.json();
  } catch {
    return json({ error: "Format permintaan tidak valid." }, 400);
  }

  const password = typeof payload.password === "string" ? payload.password : "";
  if (!safeEqual(password, env.APP_PASSWORD)) {
    return json({ error: "Password akses salah." }, 401);
  }

  return json({ ok: true }, 200);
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
