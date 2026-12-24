import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Input only. Indicates the type of the disk.
enum DataDiskDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskTypeUnspecified("DISK_TYPE_UNSPECIFIED"),
  pdStandard("PD_STANDARD"),
  pdSsd("PD_SSD"),
  pdBalanced("PD_BALANCED"),
  pdExtreme("PD_EXTREME");

  static DataDiskDiskType fromValue(String value) => switch (value) {
    "DISK_TYPE_UNSPECIFIED" => .diskTypeUnspecified,
    "PD_STANDARD" => .pdStandard,
    "PD_SSD" => .pdSsd,
    "PD_BALANCED" => .pdBalanced,
    "PD_EXTREME" => .pdExtreme,
    _ => throw ArgumentError('Unknown DataDiskDiskType value: $value'),
  };
}
