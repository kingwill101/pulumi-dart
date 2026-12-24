import 'package:pulumi/pulumi.dart' as pulumi;

/// The disk type to use in the VM.
enum TargetVMDetailsDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskTypeUnspecified("DISK_TYPE_UNSPECIFIED"),
  standard("STANDARD"),
  balanced("BALANCED"),
  ssd("SSD");

  static TargetVMDetailsDiskType fromValue(String value) => switch (value) {
    "DISK_TYPE_UNSPECIFIED" => .diskTypeUnspecified,
    "STANDARD" => .standard,
    "BALANCED" => .balanced,
    "SSD" => .ssd,
    _ => throw ArgumentError('Unknown TargetVMDetailsDiskType value: $value'),
  };
}
