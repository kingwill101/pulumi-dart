// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_iam_compute_beta.dart';
import 'condition_op_compute_beta.dart';
import 'condition_sys_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const ConditionComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionIamComputeBeta?>? iam,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionOpComputeBeta?>? op,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? svc,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionSysComputeBeta?>? sys,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam':
          ?pulumi.Input.mapOptionalInputValue<ConditionIamComputeBeta, String>(
            iam,
            (value) => value.wireValue,
          ),
      'op': ?pulumi.Input.mapOptionalInputValue<ConditionOpComputeBeta, String>(
        op,
        (value) => value.wireValue,
      ),
      'svc': ?svc,
      'sys':
          ?pulumi.Input.mapOptionalInputValue<ConditionSysComputeBeta, String>(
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
        ConditionIamComputeBeta.fromValue,
      ),
      op: pulumi.decodeEnumOptionalInput(
        map['op'],
        ConditionOpComputeBeta.fromValue,
      ),
      svc: pulumi.decodeOptionalInput(map['svc'], pulumi.decodeString),
      sys: pulumi.decodeEnumOptionalInput(
        map['sys'],
        ConditionSysComputeBeta.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
