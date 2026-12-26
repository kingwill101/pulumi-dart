import 'package:http/http.dart' as http;

/// Non-web fallback (server compile): a plain HTTP client.
http.Client createHttpClient() => http.Client();
