import 'package:pulumi/pulumi.dart' as pulumi;

/// Data source type.
enum SourceTypeMigrationcenterV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sourceTypeUnknown("SOURCE_TYPE_UNKNOWN"),
  sourceTypeUpload("SOURCE_TYPE_UPLOAD"),
  sourceTypeGuestOsScan("SOURCE_TYPE_GUEST_OS_SCAN"),
  sourceTypeInventoryScan("SOURCE_TYPE_INVENTORY_SCAN"),
  sourceTypeCustom("SOURCE_TYPE_CUSTOM");

  static SourceTypeMigrationcenterV1alpha1 fromValue(String value) =>
      switch (value) {
        "SOURCE_TYPE_UNKNOWN" => .sourceTypeUnknown,
        "SOURCE_TYPE_UPLOAD" => .sourceTypeUpload,
        "SOURCE_TYPE_GUEST_OS_SCAN" => .sourceTypeGuestOsScan,
        "SOURCE_TYPE_INVENTORY_SCAN" => .sourceTypeInventoryScan,
        "SOURCE_TYPE_CUSTOM" => .sourceTypeCustom,
        _ => throw ArgumentError(
          'Unknown SourceTypeMigrationcenterV1alpha1 value: $value',
        ),
      };
}
