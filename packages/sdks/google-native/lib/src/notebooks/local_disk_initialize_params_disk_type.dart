import 'package:pulumi/pulumi.dart' as pulumi;

/// Input only. The type of the boot disk attached to this instance, defaults to standard persistent disk (`PD_STANDARD`).
enum LocalDiskInitializeParamsDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskTypeUnspecified("DISK_TYPE_UNSPECIFIED"),
  pdStandard("PD_STANDARD"),
  pdSsd("PD_SSD"),
  pdBalanced("PD_BALANCED"),
  pdExtreme("PD_EXTREME");

  static LocalDiskInitializeParamsDiskType fromValue(String value) =>
      switch (value) {
        "DISK_TYPE_UNSPECIFIED" => .diskTypeUnspecified,
        "PD_STANDARD" => .pdStandard,
        "PD_SSD" => .pdSsd,
        "PD_BALANCED" => .pdBalanced,
        "PD_EXTREME" => .pdExtreme,
        _ => throw ArgumentError(
          'Unknown LocalDiskInitializeParamsDiskType value: $value',
        ),
      };
}
