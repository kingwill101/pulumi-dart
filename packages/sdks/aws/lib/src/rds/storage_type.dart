import 'package:pulumi/pulumi.dart' as pulumi;

enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("standard"),
  gP2("gp2"),
  gP3("gp3"),
  iO1("io1");

  static StorageType fromValue(String value) => switch (value) {
    "standard" => .standard,
    "gp2" => .gP2,
    "gp3" => .gP3,
    "io1" => .iO1,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
