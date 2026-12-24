// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_password_policy_config_password_policy_enforcement_state.dart';
import 'google_cloud_identitytoolkit_admin_v2_password_policy_version.dart';

/// The configuration for the password policy on the project.
class const GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfig({
  /// Users must have a password compliant with the password policy to sign-in.
  final pulumi.Input<bool?>? forceUpgradeOnSignin,

  /// Which enforcement mode to use for the password policy.
  final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState?
  >?
  passwordPolicyEnforcementState,

  /// Must be of length 1. Contains the strength attributes for the password policy.
  final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersion>?
  >?
  passwordPolicyVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceUpgradeOnSignin': ?forceUpgradeOnSignin,
      'passwordPolicyEnforcementState':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState,
            String
          >(passwordPolicyEnforcementState, (value) => value.wireValue),
      'passwordPolicyVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersion>,
            List<Map<String, dynamic>>
          >(
            passwordPolicyVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpgradeOnSignin: pulumi.decodeOptionalInput(
        map['forceUpgradeOnSignin'],
        pulumi.decodeBool,
      ),
      passwordPolicyEnforcementState: pulumi.decodeEnumOptionalInput(
        map['passwordPolicyEnforcementState'],
        GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState
            .fromValue,
      ),
      passwordPolicyVersions: pulumi.decodeOptionalInput(
        map['passwordPolicyVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersion.fromMap,
        ),
      ),
    );
  }
}
