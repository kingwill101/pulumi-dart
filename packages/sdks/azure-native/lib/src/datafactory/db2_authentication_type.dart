import 'package:pulumi/pulumi.dart' as pulumi;

/// AuthenticationType to be used for connection. It is mutually exclusive with connectionString property.
enum Db2AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic");

  static Db2AuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown Db2AuthenticationType value: $value'),
  };
}
