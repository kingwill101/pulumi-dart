import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum GraphQLApiIntrospectionConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static GraphQLApiIntrospectionConfig fromValue(String value) =>
      switch (value) {
        "DISABLED" => .dISABLED,
        "ENABLED" => .eNABLED,
        _ => throw ArgumentError(
          'Unknown GraphQLApiIntrospectionConfig value: $value',
        ),
      };
}
