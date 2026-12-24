import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of authentication used to connect to the web table source.
enum WebAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  anonymous("Anonymous"),
  clientCertificate("ClientCertificate");

  static WebAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Anonymous" => .anonymous,
    "ClientCertificate" => .clientCertificate,
    _ => throw ArgumentError('Unknown WebAuthenticationType value: $value'),
  };
}
