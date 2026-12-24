// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_match_expr_option_recaptcha_option.dart';

class const GetSecurityPolicyRuleMatchExprOption({
  /// reCAPTCHA configuration options to be applied for the rule. If the rule does not evaluate reCAPTCHA tokens, this field has no effect.
  required final pulumi.Input<
    List<GetSecurityPolicyRuleMatchExprOptionRecaptchaOption>
  >
  recaptchaOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recaptchaOptions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleMatchExprOptionRecaptchaOption>,
            List<Map<String, dynamic>>
          >(
            recaptchaOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleMatchExprOptionRecaptchaOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recaptchaOptions: pulumi.decodeInput(
        map['recaptchaOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleMatchExprOptionRecaptchaOption.fromMap,
        ),
      ),
    );
  }
}
