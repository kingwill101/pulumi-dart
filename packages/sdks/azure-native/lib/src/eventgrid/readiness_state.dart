import 'package:pulumi/pulumi.dart' as pulumi;

/// The readiness state of the corresponding partner topic.
enum ReadinessState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNeverActivated("NeverActivated"),
  valueActivated("Activated");

  static ReadinessState fromValue(String value) => switch (value) {
    "NeverActivated" => .valueNeverActivated,
    "Activated" => .valueActivated,
    _ => throw ArgumentError('Unknown ReadinessState value: $value'),
  };
}
