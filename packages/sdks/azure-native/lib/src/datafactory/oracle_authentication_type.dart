import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type for connecting to the Oracle database. Only used for Version 2.0.
enum OracleAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic");

  static OracleAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown OracleAuthenticationType value: $value'),
  };
}
