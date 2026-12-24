// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/condition_patch.dart';
import 'type_checking_patch.dart';

/// ValidatingAdmissionPolicyStatus represents the status of an admission validation policy.
class const ValidatingAdmissionPolicyStatusPatch({
  /// conditions represent the latest available observations of a policy's current state.
  final pulumi.Input<List<ConditionPatch>?>? conditions,

  /// observedGeneration is the generation observed by the controller.
  final pulumi.Input<int?>? observedGeneration,

  /// typeChecking contains the results of type checking for each expression. Presence of this field indicates the completion of the type checking.
  final pulumi.Input<TypeCheckingPatch?>? typeChecking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<ConditionPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'observedGeneration': ?observedGeneration,
      'typeChecking':
          ?pulumi.Input.mapOptionalInputValue<
            TypeCheckingPatch,
            Map<String, dynamic>
          >(typeChecking, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ConditionPatch.fromMap),
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      typeChecking: pulumi.decodeOptionalObjectInput(
        map['typeChecking'],
        TypeCheckingPatch.fromMap,
      ),
    );
  }
}
