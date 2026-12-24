// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_iam_gameservices_v1beta.dart';
import 'condition_op_gameservices_v1beta.dart';
import 'condition_sys_gameservices_v1beta.dart';

/// A condition to be met.
class const ConditionGameservicesV1beta({
  /// Trusted attributes supplied by the IAM system.
  final pulumi.Input<ConditionIamGameservicesV1beta?>? iam,

  /// An operator to apply the subject with.
  final pulumi.Input<ConditionOpGameservicesV1beta?>? op,

  /// Trusted attributes discharged by the service.
  final pulumi.Input<String?>? svc,

  /// Trusted attributes supplied by any service that owns resources and uses the IAM system for access control.
  final pulumi.Input<ConditionSysGameservicesV1beta?>? sys,

  /// The objects of the condition.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionIamGameservicesV1beta,
            String
          >(iam, (value) => value.wireValue),
      'op':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionOpGameservicesV1beta,
            String
          >(op, (value) => value.wireValue),
      'svc': ?svc,
      'sys':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionSysGameservicesV1beta,
            String
          >(sys, (value) => value.wireValue),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeEnumOptionalInput(
        map['iam'],
        ConditionIamGameservicesV1beta.fromValue,
      ),
      op: pulumi.decodeEnumOptionalInput(
        map['op'],
        ConditionOpGameservicesV1beta.fromValue,
      ),
      svc: pulumi.decodeOptionalInput(map['svc'], pulumi.decodeString),
      sys: pulumi.decodeEnumOptionalInput(
        map['sys'],
        ConditionSysGameservicesV1beta.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
