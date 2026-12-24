// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_level_combining_function.dart';
import 'condition.dart';

/// `BasicLevel` is an `AccessLevel` using a set of recommended features.
class const BasicLevel({
  /// How the `conditions` list should be combined to determine if a request is granted this `AccessLevel`. If AND is used, each `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. If OR is used, at least one `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. Default behavior is AND.
  final pulumi.Input<BasicLevelCombiningFunction?>? combiningFunction,

  /// A list of requirements for the `AccessLevel` to be granted.
  required final pulumi.Input<List<Condition>> conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combiningFunction':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLevelCombiningFunction,
            String
          >(combiningFunction, (value) => value.wireValue),
      'conditions':
          pulumi
              .Input.mapInputValue<List<Condition>, List<Map<String, dynamic>>>(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combiningFunction: pulumi.decodeEnumOptionalInput(
        map['combiningFunction'],
        BasicLevelCombiningFunction.fromValue,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
    );
  }
}
