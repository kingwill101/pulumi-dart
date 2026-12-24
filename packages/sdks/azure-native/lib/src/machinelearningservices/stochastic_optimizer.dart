import 'package:pulumi/pulumi.dart' as pulumi;

/// Stochastic optimizer for image models.
enum StochasticOptimizer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  sgd("Sgd"),
  adam("Adam"),
  adamw("Adamw");

  static StochasticOptimizer fromValue(String value) => switch (value) {
    "None" => .none,
    "Sgd" => .sgd,
    "Adam" => .adam,
    "Adamw" => .adamw,
    _ => throw ArgumentError('Unknown StochasticOptimizer value: $value'),
  };
}
