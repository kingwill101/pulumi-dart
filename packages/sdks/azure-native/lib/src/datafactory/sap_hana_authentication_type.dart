import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to be used to connect to the SAP HANA server.
enum SapHanaAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  windows("Windows");

  static SapHanaAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown SapHanaAuthenticationType value: $value'),
  };
}
