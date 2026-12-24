// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a Sampling Algorithm that generates values randomly
class RandomSamplingAlgorithmResponse {
  /// The specific type of random algorithm
  final pulumi.Input<String?>? rule;

  /// Expected value is 'Random'.
  final pulumi.Input<String> samplingAlgorithmType;

  /// An optional integer to use as the seed for random number generation
  final pulumi.Input<int?>? seed;

  /// Creates a new [RandomSamplingAlgorithmResponse].
  /// [rule] The specific type of random algorithm
  /// [samplingAlgorithmType] Expected value is 'Random'.
  /// [seed] An optional integer to use as the seed for random number generation
  new({
    pulumi.Input<String?>? rule,
    required this.samplingAlgorithmType,
    this.seed,
  }) : rule = rule ?? pulumi.Input.fromValue('Random');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rule': ?rule,
      'samplingAlgorithmType': samplingAlgorithmType,
      'seed': ?seed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rule: pulumi.decodeOptionalInput(map['rule'], pulumi.decodeString),
      samplingAlgorithmType: pulumi.decodeInput(
        map['samplingAlgorithmType'],
        pulumi.decodeString,
      ),
      seed: pulumi.decodeOptionalInput(map['seed'], pulumi.decodeInt),
    );
  }
}
