// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_iam.dart';
import 'condition_op.dart';
import 'condition_sys.dart';

/// A condition to be met.
class const Condition({
  /// Trusted attributes supplied by the IAM system.
  final pulumi.Input<ConditionIam?>? iam,

  /// An operator to apply the subject with.
  final pulumi.Input<ConditionOp?>? op,

  /// Trusted attributes discharged by the service.
  final pulumi.Input<String?>? svc,

  /// Trusted attributes supplied by any service that owns resources and uses the IAM system for access control.
  final pulumi.Input<ConditionSys?>? sys,

  /// The objects of the condition.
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
