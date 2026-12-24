// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyRuleMatcherExprOptionsRecaptchaOptionsResponseComputeBeta({
  /// A list of site keys to be used during the validation of reCAPTCHA action-tokens. The provided site keys need to be created from reCAPTCHA API under the same project where the security policy is created.
  required final pulumi.Input<List<String>> actionTokenSiteKeys,

  /// A list of site keys to be used during the validation of reCAPTCHA session-tokens. The provided site keys need to be created from reCAPTCHA API under the same project where the security policy is created.
  required final pulumi.Input<List<String>> sessionTokenSiteKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionTokenSiteKeys': actionTokenSiteKeys,
      'sessionTokenSiteKeys': sessionTokenSiteKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionTokenSiteKeys: pulumi.decodeInput(
        map['actionTokenSiteKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionTokenSiteKeys: pulumi.decodeInput(
        map['sessionTokenSiteKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
