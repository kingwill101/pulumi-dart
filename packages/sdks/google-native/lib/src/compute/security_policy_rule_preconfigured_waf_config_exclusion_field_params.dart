// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_field_params_op.dart';

class const SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParams({
  /// The match operator for the field.
  final pulumi.Input<
    SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp?
  >?
  op,

  /// The value of the field.
  final pulumi.Input<String?>? val,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'op':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp,
            String
          >(op, (value) => value.wireValue),
      'val': ?val,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      op: pulumi.decodeEnumOptionalInput(
        map['op'],
        SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp
            .fromValue,
      ),
      val: pulumi.decodeOptionalInput(map['val'], pulumi.decodeString),
    );
  }
}
