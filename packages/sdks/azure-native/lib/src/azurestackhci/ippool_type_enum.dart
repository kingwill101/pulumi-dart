import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the IP Pool [vm, vippool]
enum IPPoolTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vm("vm"),
  vippool("vippool");

  static IPPoolTypeEnum fromValue(String value) => switch (value) {
    "vm" => .vm,
    "vippool" => .vippool,
    _ => throw ArgumentError('Unknown IPPoolTypeEnum value: $value'),
  };
}
