import 'package:pulumi/pulumi.dart' as pulumi;

/// AuthenticationType to be used for connection.
enum SybaseAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  windows("Windows");

  static SybaseAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown SybaseAuthenticationType value: $value'),
  };
}
