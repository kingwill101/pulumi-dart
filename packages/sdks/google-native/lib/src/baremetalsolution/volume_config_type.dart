import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this Volume.
enum VolumeConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  flash("FLASH"),
  disk("DISK");

  static VolumeConfigType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "FLASH" => .flash,
    "DISK" => .disk,
    _ => throw ArgumentError('Unknown VolumeConfigType value: $value'),
  };
}
