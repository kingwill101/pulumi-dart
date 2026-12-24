import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to be used to connect to the HTTP server.
enum HttpAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  anonymous("Anonymous"),
  digest("Digest"),
  windows("Windows"),
  clientCertificate("ClientCertificate");

  static HttpAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Anonymous" => .anonymous,
    "Digest" => .digest,
    "Windows" => .windows,
    "ClientCertificate" => .clientCertificate,
    _ => throw ArgumentError('Unknown HttpAuthenticationType value: $value'),
  };
}
