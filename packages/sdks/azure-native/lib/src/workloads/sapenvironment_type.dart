import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the environment type - Production/Non Production.
enum SAPEnvironmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nonProd("NonProd"),
  prod("Prod");

  static SAPEnvironmentType fromValue(String value) => switch (value) {
    "NonProd" => .nonProd,
    "Prod" => .prod,
    _ => throw ArgumentError('Unknown SAPEnvironmentType value: $value'),
  };
}
