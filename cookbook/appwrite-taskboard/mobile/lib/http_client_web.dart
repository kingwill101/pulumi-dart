import 'package:http/browser_client.dart';
import 'package:http/http.dart' as http;

/// Browser client with credentials enabled, so the Routed session cookie
/// set by `POST /api/session` is stored and replayed on later calls
/// (including after a page refresh).
http.Client createHttpClient() => BrowserClient()..withCredentials = true;
