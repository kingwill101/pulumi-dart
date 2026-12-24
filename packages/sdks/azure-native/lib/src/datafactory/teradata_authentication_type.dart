import 'package:pulumi/pulumi.dart' as pulumi;

/// AuthenticationType to be used for connection.
enum TeradataAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  windows("Windows");

  static TeradataAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Windows" => .windows,
    _ => throw ArgumentError(
      'Unknown TeradataAuthenticationType value: $value',
    ),
  };
}
