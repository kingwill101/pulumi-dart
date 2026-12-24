import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the actual VHD file [vhd, vhdx]
enum DiskFileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vhdx("vhdx"),
  vhd("vhd");

  static DiskFileFormat fromValue(String value) => switch (value) {
    "vhdx" => .vhdx,
    "vhd" => .vhd,
    _ => throw ArgumentError('Unknown DiskFileFormat value: $value'),
  };
}
