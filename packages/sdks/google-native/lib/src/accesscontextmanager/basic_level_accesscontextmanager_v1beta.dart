// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_level_combining_function_accesscontextmanager_v1beta.dart';
import 'condition_accesscontextmanager_v1beta.dart';

/// `BasicLevel` is an `AccessLevel` using a set of recommended features.
class const BasicLevelAccesscontextmanagerV1beta({
  /// How the `conditions` list should be combined to determine if a request is granted this `AccessLevel`. If AND is used, each `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. If OR is used, at least one `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. Default behavior is AND.
  final pulumi.Input<BasicLevelCombiningFunctionAccesscontextmanagerV1beta?>?
  combiningFunction,

  /// A list of requirements for the `AccessLevel` to be granted.
  required final pulumi.Input<List<ConditionAccesscontextmanagerV1beta>>
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combiningFunction':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLevelCombiningFunctionAccesscontextmanagerV1beta,
            String
          >(combiningFunction, (value) => value.wireValue),
      'conditions':
          pulumi.Input.mapInputValue<
            List<ConditionAccesscontextmanagerV1beta>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionAccesscontextmanagerV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combiningFunction: pulumi.decodeEnumOptionalInput(
        map['combiningFunction'],
        BasicLevelCombiningFunctionAccesscontextmanagerV1beta.fromValue,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionAccesscontextmanagerV1beta.fromMap,
        ),
      ),
    );
  }
}
