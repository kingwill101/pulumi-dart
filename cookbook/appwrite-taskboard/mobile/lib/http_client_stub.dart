import 'package:http/http.dart' as http;

/// Native fallback: a plain HTTP client. (Native cookie persistence for
/// the Routed session is out of scope for this demo; the deployed shell
/// is the web build.)
http.Client createHttpClient() => http.Client();
