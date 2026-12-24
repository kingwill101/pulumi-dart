import 'package:pulumi/pulumi.dart' as pulumi;

/// The extended location type. Allowed value: 'CustomLocation'
enum ExtendedLocationTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustomLocation("CustomLocation");

  static ExtendedLocationTypes fromValue(String value) => switch (value) {
    "CustomLocation" => .valueCustomLocation,
    _ => throw ArgumentError('Unknown ExtendedLocationTypes value: $value'),
  };
}
