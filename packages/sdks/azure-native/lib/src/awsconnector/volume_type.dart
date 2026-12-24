import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum VolumeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gp2("gp2"),
  gp3("gp3"),
  io1("io1"),
  standard("standard");

  static VolumeType fromValue(String value) => switch (value) {
    "gp2" => .gp2,
    "gp3" => .gp3,
    "io1" => .io1,
    "standard" => .standard,
    _ => throw ArgumentError('Unknown VolumeType value: $value'),
  };
}
