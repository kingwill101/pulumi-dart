// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_recaptcha_config_email_password_enforcement_state.dart';
import 'google_cloud_identitytoolkit_admin_v2_recaptcha_managed_rule.dart';

/// The reCAPTCHA Enterprise integration config.
class const GoogleCloudIdentitytoolkitAdminV2RecaptchaConfig({
  /// The reCAPTCHA config for email/password provider, containing the enforcement status. The email/password provider contains all related user flows protected by reCAPTCHA.
  final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState?
  >?
  emailPasswordEnforcementState,

  /// The managed rules for authentication action based on reCAPTCHA scores. The rules are shared across providers for a given tenant project.
  final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRule>?
  >?
  managedRules,

  /// Whether to use the account defender for reCAPTCHA assessment. Defaults to `false`.
  final pulumi.Input<bool?>? useAccountDefender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailPasswordEnforcementState':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState,
            String
          >(emailPasswordEnforcementState, (value) => value.wireValue),
      'managedRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRule>,
            List<Map<String, dynamic>>
          >(
            managedRules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'useAccountDefender': ?useAccountDefender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailPasswordEnforcementState: pulumi.decodeEnumOptionalInput(
        map['emailPasswordEnforcementState'],
        GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState
            .fromValue,
      ),
      managedRules: pulumi.decodeOptionalInput(
        map['managedRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRule.fromMap,
        ),
      ),
      useAccountDefender: pulumi.decodeOptionalInput(
        map['useAccountDefender'],
        pulumi.decodeBool,
      ),
    );
  }
}
