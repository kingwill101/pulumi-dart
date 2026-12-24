import 'package:pulumi/pulumi.dart' as pulumi;

/// The specific type of random algorithm
enum RandomSamplingAlgorithmRule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  random("Random"),
  sobol("Sobol");

  static RandomSamplingAlgorithmRule fromValue(String value) => switch (value) {
    "Random" => .random,
    "Sobol" => .sobol,
    _ => throw ArgumentError(
      'Unknown RandomSamplingAlgorithmRule value: $value',
    ),
  };
}
