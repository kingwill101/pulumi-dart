import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the extended location.
enum ExtendedLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  edgeZone("EdgeZone"),
  customLocation("CustomLocation");

  static ExtendedLocationType fromValue(String value) => switch (value) {
    "EdgeZone" => .edgeZone,
    "CustomLocation" => .customLocation,
    _ => throw ArgumentError('Unknown ExtendedLocationType value: $value'),
  };
}
