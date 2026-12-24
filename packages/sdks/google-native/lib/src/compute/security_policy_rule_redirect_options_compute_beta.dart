// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_redirect_options_type_compute_beta.dart';

class const SecurityPolicyRuleRedirectOptionsComputeBeta({
  /// Target for the redirect action. This is required if the type is EXTERNAL_302 and cannot be specified for GOOGLE_RECAPTCHA.
  final pulumi.Input<String?>? target,

  /// Type of the redirect action.
  final pulumi.Input<SecurityPolicyRuleRedirectOptionsTypeComputeBeta?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target': ?target,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyRuleRedirectOptionsTypeComputeBeta,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        SecurityPolicyRuleRedirectOptionsTypeComputeBeta.fromValue,
      ),
    );
  }
}
