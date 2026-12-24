import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The algorithm used for generating hyperparameter values, along with configuration properties
enum SamplingAlgorithmType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  grid("Grid"),
  random("Random"),
  bayesian("Bayesian");

  static SamplingAlgorithmType fromValue(String value) => switch (value) {
    "Grid" => .grid,
    "Random" => .random,
    "Bayesian" => .bayesian,
    _ => throw ArgumentError('Unknown SamplingAlgorithmType value: $value'),
  };
}
