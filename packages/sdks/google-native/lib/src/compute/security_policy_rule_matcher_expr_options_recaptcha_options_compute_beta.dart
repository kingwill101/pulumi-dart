// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyRuleMatcherExprOptionsRecaptchaOptionsComputeBeta({
  /// A list of site keys to be used during the validation of reCAPTCHA action-tokens. The provided site keys need to be created from reCAPTCHA API under the same project where the security policy is created.
  final pulumi.Input<List<String>?>? actionTokenSiteKeys,

  /// A list of site keys to be used during the validation of reCAPTCHA session-tokens. The provided site keys need to be created from reCAPTCHA API under the same project where the security policy is created.
  final pulumi.Input<List<String>?>? sessionTokenSiteKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionTokenSiteKeys': ?actionTokenSiteKeys,
      'sessionTokenSiteKeys': ?sessionTokenSiteKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionTokenSiteKeys: pulumi.decodeOptionalInput(
        map['actionTokenSiteKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionTokenSiteKeys: pulumi.decodeOptionalInput(
        map['sessionTokenSiteKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
