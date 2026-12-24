import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The compute power action.
enum ComputePowerAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  start("Start"),
  stop("Stop");

  static ComputePowerAction fromValue(String value) => switch (value) {
    "Start" => .start,
    "Stop" => .stop,
    _ => throw ArgumentError('Unknown ComputePowerAction value: $value'),
  };
}
