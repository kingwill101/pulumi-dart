// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_recaptcha_key_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_recaptcha_managed_rule_response.dart';

/// The reCAPTCHA Enterprise integration config.
class const GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigResponse({
  /// The reCAPTCHA config for email/password provider, containing the enforcement status. The email/password provider contains all related user flows protected by reCAPTCHA.
  required final pulumi.Input<String> emailPasswordEnforcementState,

  /// The managed rules for authentication action based on reCAPTCHA scores. The rules are shared across providers for a given tenant project.
  required final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleResponse>
  >
  managedRules,

  /// The reCAPTCHA keys.
  required final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2RecaptchaKeyResponse>
  >
  recaptchaKeys,

  /// Whether to use the account defender for reCAPTCHA assessment. Defaults to `false`.
  required final pulumi.Input<bool> useAccountDefender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailPasswordEnforcementState': emailPasswordEnforcementState,
      'managedRules':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleResponse>,
            List<Map<String, dynamic>>
          >(
            managedRules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recaptchaKeys':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2RecaptchaKeyResponse>,
            List<Map<String, dynamic>>
          >(
            recaptchaKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2RecaptchaKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'useAccountDefender': useAccountDefender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailPasswordEnforcementState: pulumi.decodeInput(
        map['emailPasswordEnforcementState'],
        pulumi.decodeString,
      ),
      managedRules: pulumi.decodeInput(
        map['managedRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleResponse.fromMap,
        ),
      ),
      recaptchaKeys: pulumi.decodeInput(
        map['recaptchaKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2RecaptchaKeyResponse.fromMap,
        ),
      ),
      useAccountDefender: pulumi.decodeInput(
        map['useAccountDefender'],
        pulumi.decodeBool,
      ),
    );
  }
}
