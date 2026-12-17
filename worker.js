export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    // Keep the app root canonical.
    if (url.pathname === "/app") {
      url.pathname = "/app/";
      return Response.redirect(url.toString(), 308);
    }

    // The Vite app is a client-side SPA. Serve its entry point for
    // extensionless routes such as /app/chats/123 while leaving assets intact.
    if (url.pathname.startsWith("/app/")) {
      const lastSegment = url.pathname.split("/").pop() || "";
      if (!lastSegment.includes(".")) {
        url.pathname = "/app/index.html";
        return env.ASSETS.fetch(new Request(url, request));
      }
    }

    return env.ASSETS.fetch(request);
  }
};
