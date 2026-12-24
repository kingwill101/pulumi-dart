import 'package:pulumi/pulumi.dart' as pulumi;

/// East-West gateway visibility.
enum EastWestGatewayVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  internal("Internal"),
  external("External");

  static EastWestGatewayVisibility fromValue(String value) => switch (value) {
    "Internal" => .internal,
    "External" => .external,
    _ => throw ArgumentError('Unknown EastWestGatewayVisibility value: $value'),
  };
}
