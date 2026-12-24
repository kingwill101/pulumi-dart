// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_password_policy_version_response.dart';

/// The configuration for the password policy on the project.
class const GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigResponse({
  /// Users must have a password compliant with the password policy to sign-in.
  required final pulumi.Input<bool> forceUpgradeOnSignin,

  /// The last time the password policy on the project was updated.
  required final pulumi.Input<String> lastUpdateTime,

  /// Which enforcement mode to use for the password policy.
  required final pulumi.Input<String> passwordPolicyEnforcementState,

  /// Must be of length 1. Contains the strength attributes for the password policy.
  required final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersionResponse>
  >
  passwordPolicyVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceUpgradeOnSignin': forceUpgradeOnSignin,
      'lastUpdateTime': lastUpdateTime,
      'passwordPolicyEnforcementState': passwordPolicyEnforcementState,
      'passwordPolicyVersions':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersionResponse
            >,
            List<Map<String, dynamic>>
          >(
            passwordPolicyVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpgradeOnSignin: pulumi.decodeInput(
        map['forceUpgradeOnSignin'],
        pulumi.decodeBool,
      ),
      lastUpdateTime: pulumi.decodeInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      passwordPolicyEnforcementState: pulumi.decodeInput(
        map['passwordPolicyEnforcementState'],
        pulumi.decodeString,
      ),
      passwordPolicyVersions: pulumi.decodeInput(
        map['passwordPolicyVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersionResponse
              .fromMap,
        ),
      ),
    );
  }
}
