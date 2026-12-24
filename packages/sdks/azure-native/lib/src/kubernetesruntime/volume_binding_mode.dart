import 'package:pulumi/pulumi.dart' as pulumi;

/// Binding mode of volumes: Immediate, WaitForFirstConsumer
enum VolumeBindingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  immediate("Immediate"),
  waitForFirstConsumer("WaitForFirstConsumer");

  static VolumeBindingMode fromValue(String value) => switch (value) {
    "Immediate" => .immediate,
    "WaitForFirstConsumer" => .waitForFirstConsumer,
    _ => throw ArgumentError('Unknown VolumeBindingMode value: $value'),
  };
}
