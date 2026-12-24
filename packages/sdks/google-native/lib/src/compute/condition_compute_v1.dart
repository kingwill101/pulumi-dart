// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_iam_compute_v1.dart';
import 'condition_op_compute_v1.dart';
import 'condition_sys_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const ConditionComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionIamComputeV1?>? iam,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionOpComputeV1?>? op,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? svc,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionSysComputeV1?>? sys,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam': ?pulumi.Input.mapOptionalInputValue<ConditionIamComputeV1, String>(
        iam,
        (value) => value.wireValue,
      ),
      'op': ?pulumi.Input.mapOptionalInputValue<ConditionOpComputeV1, String>(
        op,
        (value) => value.wireValue,
      ),
      'svc': ?svc,
      'sys': ?pulumi.Input.mapOptionalInputValue<ConditionSysComputeV1, String>(
        sys,
        (value) => value.wireValue,
      ),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeEnumOptionalInput(
        map['iam'],
        ConditionIamComputeV1.fromValue,
      ),
      op: pulumi.decodeEnumOptionalInput(
        map['op'],
        ConditionOpComputeV1.fromValue,
      ),
      svc: pulumi.decodeOptionalInput(map['svc'], pulumi.decodeString),
      sys: pulumi.decodeEnumOptionalInput(
        map['sys'],
        ConditionSysComputeV1.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
