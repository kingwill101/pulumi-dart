// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_iam.dart';
import 'condition_op.dart';
import 'condition_sys.dart';

/// This is deprecated and has no effect. Do not use.
class const Condition({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionIam?>? iam,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionOp?>? op,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? svc,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<ConditionSys?>? sys,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam': ?pulumi.Input.mapOptionalInputValue<ConditionIam, String>(
        iam,
        (value) => value.wireValue,
      ),
      'op': ?pulumi.Input.mapOptionalInputValue<ConditionOp, String>(
        op,
        (value) => value.wireValue,
      ),
      'svc': ?svc,
      'sys': ?pulumi.Input.mapOptionalInputValue<ConditionSys, String>(
        sys,
        (value) => value.wireValue,
      ),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeEnumOptionalInput(map['iam'], ConditionIam.fromValue),
      op: pulumi.decodeEnumOptionalInput(map['op'], ConditionOp.fromValue),
      svc: pulumi.decodeOptionalInput(map['svc'], pulumi.decodeString),
      sys: pulumi.decodeEnumOptionalInput(map['sys'], ConditionSys.fromValue),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
