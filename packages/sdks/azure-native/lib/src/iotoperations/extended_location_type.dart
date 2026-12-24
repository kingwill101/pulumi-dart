import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of ExtendedLocation.
enum ExtendedLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customLocation("CustomLocation");

  static ExtendedLocationType fromValue(String value) => switch (value) {
    "CustomLocation" => .customLocation,
    _ => throw ArgumentError('Unknown ExtendedLocationType value: $value'),
  };
}
