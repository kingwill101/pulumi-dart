import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DeviceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ebs("ebs"),
  instanceStore("instance-store");

  static DeviceType fromValue(String value) => switch (value) {
    "ebs" => .ebs,
    "instance-store" => .instanceStore,
    _ => throw ArgumentError('Unknown DeviceType value: $value'),
  };
}
