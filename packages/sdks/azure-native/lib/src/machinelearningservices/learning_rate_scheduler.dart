import 'package:pulumi/pulumi.dart' as pulumi;

/// Learning rate scheduler enum.
enum LearningRateScheduler(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  warmupCosine("WarmupCosine"),
  step("Step");

  static LearningRateScheduler fromValue(String value) => switch (value) {
    "None" => .none,
    "WarmupCosine" => .warmupCosine,
    "Step" => .step,
    _ => throw ArgumentError('Unknown LearningRateScheduler value: $value'),
  };
}
