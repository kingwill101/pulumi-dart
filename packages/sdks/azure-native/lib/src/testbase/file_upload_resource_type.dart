import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource type for file uploading.
enum FileUploadResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePackage("Package"),
  valueVHD("VHD");

  static FileUploadResourceType fromValue(String value) => switch (value) {
    "Package" => .valuePackage,
    "VHD" => .valueVHD,
    _ => throw ArgumentError('Unknown FileUploadResourceType value: $value'),
  };
}
