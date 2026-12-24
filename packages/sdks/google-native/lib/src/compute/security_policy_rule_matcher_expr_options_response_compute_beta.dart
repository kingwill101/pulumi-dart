// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_matcher_expr_options_recaptcha_options_response_compute_beta.dart';

class const SecurityPolicyRuleMatcherExprOptionsResponseComputeBeta({
  /// reCAPTCHA configuration options to be applied for the rule. If the rule does not evaluate reCAPTCHA tokens, this field will have no effect.
  required final pulumi.Input<
    SecurityPolicyRuleMatcherExprOptionsRecaptchaOptionsResponseComputeBeta
  >
  recaptchaOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recaptchaOptions':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatcherExprOptionsRecaptchaOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(recaptchaOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recaptchaOptions: pulumi.decodeObjectInput(
        map['recaptchaOptions'],
        SecurityPolicyRuleMatcherExprOptionsRecaptchaOptionsResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
