import 'package:pulumi/pulumi.dart' as pulumi;

/// It is type of the extended location.
enum GalleryExtendedLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  edgeZone("EdgeZone"),
  unknown("Unknown");

  static GalleryExtendedLocationType fromValue(String value) => switch (value) {
    "EdgeZone" => .edgeZone,
    "Unknown" => .unknown,
    _ => throw ArgumentError(
      'Unknown GalleryExtendedLocationType value: $value',
    ),
  };
}
