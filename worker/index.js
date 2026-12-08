// Cloudflare Worker for d66nh.nl. Static files (dist/) are served by the assets binding
// before this script runs; the script handles everything else.
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.hostname === "www.d66nh.nl") {
      url.hostname = "d66nh.nl";
      return Response.redirect(url.toString(), 301);
    }
    if (url.pathname === "/") {
      return Response.redirect(`${url.origin}/kiezerskaart/`, 302);
    }
    return env.ASSETS.fetch(request);
  },
};
