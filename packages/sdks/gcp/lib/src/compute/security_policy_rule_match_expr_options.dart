// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_match_expr_options_recaptcha_options.dart';

class const SecurityPolicyRuleMatchExprOptions({
  /// reCAPTCHA configuration options to be applied for the rule. If the rule does not evaluate reCAPTCHA tokens, this field has no effect.
  /// Structure is documented below.
  required final pulumi.Input<
    SecurityPolicyRuleMatchExprOptionsRecaptchaOptions
  >
  recaptchaOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recaptchaOptions':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatchExprOptionsRecaptchaOptions,
            Map<String, dynamic>
          >(recaptchaOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recaptchaOptions: pulumi.decodeObjectInput(
        map['recaptchaOptions'],
        SecurityPolicyRuleMatchExprOptionsRecaptchaOptions.fromMap,
      ),
    );
  }
}
