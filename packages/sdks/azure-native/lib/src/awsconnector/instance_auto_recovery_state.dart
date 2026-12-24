import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceAutoRecoveryState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("default"),
  disabled("disabled");

  static InstanceAutoRecoveryState fromValue(String value) => switch (value) {
    "default" => .default_,
    "disabled" => .disabled,
    _ => throw ArgumentError('Unknown InstanceAutoRecoveryState value: $value'),
  };
}
