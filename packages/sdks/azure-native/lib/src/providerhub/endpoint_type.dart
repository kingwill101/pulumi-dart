import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint type.
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  canary("Canary"),
  production("Production"),
  testInProduction("TestInProduction");

  static EndpointType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Canary" => .canary,
    "Production" => .production,
    "TestInProduction" => .testInProduction,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
