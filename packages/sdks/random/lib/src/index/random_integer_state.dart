// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RandomInteger resources.
class const RandomIntegerState({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The maximum inclusive value of the range.
  final pulumi.Input<int?>? max,

  /// The minimum inclusive value of the range.
  final pulumi.Input<int?>? min,

  /// The random integer result.
  final pulumi.Input<int?>? result,

  /// A custom seed to always produce the same value.
  final pulumi.Input<String?>? seed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepers': ?keepers,
      'max': ?max,
      'min': ?min,
      'result': ?result,
      'seed': ?seed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeInt),
      seed: pulumi.decodeOptionalInput(map['seed'], pulumi.decodeString),
    );
  }
}
