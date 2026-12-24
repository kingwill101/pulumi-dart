import 'package:pulumi/pulumi.dart' as pulumi;

enum WebFunctionEndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hOMEREGION("HomeRegion"),
  mULTIREGION("MultiRegion"),
  pERREGION("PerRegion");

  static WebFunctionEndpointType fromValue(String value) => switch (value) {
    "HomeRegion" => .hOMEREGION,
    "MultiRegion" => .mULTIREGION,
    "PerRegion" => .pERREGION,
    _ => throw ArgumentError('Unknown WebFunctionEndpointType value: $value'),
  };
}
