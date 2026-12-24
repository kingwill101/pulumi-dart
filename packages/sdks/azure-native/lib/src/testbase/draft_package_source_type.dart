import 'package:pulumi/pulumi.dart' as pulumi;

/// The source type.
enum DraftPackageSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNative("Native"),
  valueIntuneWin("IntuneWin"),
  valueTestBasePackage("TestBasePackage"),
  valueGalleryApp("GalleryApp"),
  valueIntuneEnrollment("IntuneEnrollment");

  static DraftPackageSourceType fromValue(String value) => switch (value) {
    "Native" => .valueNative,
    "IntuneWin" => .valueIntuneWin,
    "TestBasePackage" => .valueTestBasePackage,
    "GalleryApp" => .valueGalleryApp,
    "IntuneEnrollment" => .valueIntuneEnrollment,
    _ => throw ArgumentError('Unknown DraftPackageSourceType value: $value'),
  };
}
