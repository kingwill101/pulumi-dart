import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint type.
enum EndpointTypeResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  canary("Canary"),
  production("Production"),
  testInProduction("TestInProduction");

  static EndpointTypeResourceType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Canary" => .canary,
    "Production" => .production,
    "TestInProduction" => .testInProduction,
    _ => throw ArgumentError('Unknown EndpointTypeResourceType value: $value'),
  };
}
