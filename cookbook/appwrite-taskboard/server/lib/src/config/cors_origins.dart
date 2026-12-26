/// Origins allowed to call this API from a browser: the deployed web and
/// mobile-web shells, plus the usual local dev origins. Browsers send a
/// CORS preflight for the `Authorization` header the shells attach, so
/// without CORS headers the response is blocked client-side ("Load failed"
/// in Flutter web) even though the request is well-formed.
const defaultCorsOrigins = [
  'https://taskboard-web.appwrite.network',
  'https://taskboard-mobile-web.appwrite.network',
  'http://localhost:8080',
  'http://127.0.0.1:8080',
];
