import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the Gateway resource.
enum GatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public");

  static GatewayType fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    _ => throw ArgumentError('Unknown GatewayType value: $value'),
  };
}
