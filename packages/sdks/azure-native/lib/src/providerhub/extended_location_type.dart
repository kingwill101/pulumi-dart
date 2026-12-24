import 'package:pulumi/pulumi.dart' as pulumi;

/// The type.
enum ExtendedLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  customLocation("CustomLocation"),
  edgeZone("EdgeZone"),
  arcZone("ArcZone");

  static ExtendedLocationType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "CustomLocation" => .customLocation,
    "EdgeZone" => .edgeZone,
    "ArcZone" => .arcZone,
    _ => throw ArgumentError('Unknown ExtendedLocationType value: $value'),
  };
}
