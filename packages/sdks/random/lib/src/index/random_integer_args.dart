// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_integer_random_integer_args_doc}
/// The set of arguments for RandomInteger.
/// {@endtemplate}
/// {@macro pulumi_index_random_integer_random_integer_args_doc}
class const RandomIntegerArgs({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The maximum inclusive value of the range.
  required final pulumi.Input<int> max,

  /// The minimum inclusive value of the range.
  required final pulumi.Input<int> min,

  /// A custom seed to always produce the same value.
  final pulumi.Input<String?>? seed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepers': ?keepers,
      'max': max,
      'min': min,
      'seed': ?seed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      max: pulumi.decodeInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeInput(map['min'], pulumi.decodeInt),
      seed: pulumi.decodeOptionalInput(map['seed'], pulumi.decodeString),
    );
  }
}
