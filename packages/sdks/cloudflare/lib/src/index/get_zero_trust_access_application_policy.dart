// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_policy_approval_group.dart';
import 'get_zero_trust_access_application_policy_connection_rules.dart';
import 'get_zero_trust_access_application_policy_exclude.dart';
import 'get_zero_trust_access_application_policy_include.dart';
import 'get_zero_trust_access_application_policy_mfa_config.dart';
import 'get_zero_trust_access_application_policy_require.dart';

class const GetZeroTrustAccessApplicationPolicy({
  /// Administrators who can approve a temporary authentication request.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationPolicyApprovalGroup>
  >
  approvalGroups,

  /// Requires the user to request access from an administrator at the start of each session.
  required final pulumi.Input<bool> approvalRequired,

  /// The rules that define how users may connect to the targets secured by your application.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyConnectionRules
  >
  connectionRules,
  required final pulumi.Input<String> createdAt,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  required final pulumi.Input<String> decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  required final pulumi.Input<List<GetZeroTrustAccessApplicationPolicyExclude>>
  excludes,

  /// The UUID of the policy
  required final pulumi.Input<String> id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<List<GetZeroTrustAccessApplicationPolicyInclude>>
  includes,

  /// Require this application to be served in an isolated browser for users matching this policy. 'Client Web Isolation' must be on for the account in order to use this feature.
  required final pulumi.Input<bool> isolationRequired,

  /// Configures multi-factor authentication (MFA) settings for this policy. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyMfaConfig>
  mfaConfig,

  /// The name of the Access policy.
  required final pulumi.Input<String> name,

  /// The order of execution for this policy. Must be unique for each policy within an app.
  required final pulumi.Input<int> precedence,

  /// A custom message that will appear on the purpose justification screen.
  required final pulumi.Input<String> purposeJustificationPrompt,

  /// Require users to enter a justification when they log in to the application.
  required final pulumi.Input<bool> purposeJustificationRequired,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  required final pulumi.Input<List<GetZeroTrustAccessApplicationPolicyRequire>>
  requires,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  required final pulumi.Input<String> sessionDuration,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalGroups':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationPolicyApprovalGroup>,
            List<Map<String, dynamic>>
          >(
            approvalGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationPolicyApprovalGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalRequired': approvalRequired,
      'connectionRules':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'createdAt': createdAt,
      'decision': decision,
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationPolicyExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationPolicyExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'includes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationPolicyInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationPolicyInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isolationRequired': isolationRequired,
      'mfaConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': name,
      'precedence': precedence,
      'purposeJustificationPrompt': purposeJustificationPrompt,
      'purposeJustificationRequired': purposeJustificationRequired,
      'requires':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationPolicyRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationPolicyRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionDuration': sessionDuration,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalGroups: pulumi.decodeInput(
        map['approvalGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationPolicyApprovalGroup.fromMap,
        ),
      ),
      approvalRequired: pulumi.decodeInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      connectionRules: pulumi.decodeObjectInput(
        map['connectionRules'],
        GetZeroTrustAccessApplicationPolicyConnectionRules.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      decision: pulumi.decodeInput(map['decision'], pulumi.decodeString),
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationPolicyExclude.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationPolicyInclude.fromMap,
        ),
      ),
      isolationRequired: pulumi.decodeInput(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
      mfaConfig: pulumi.decodeObjectInput(
        map['mfaConfig'],
        GetZeroTrustAccessApplicationPolicyMfaConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeInt),
      purposeJustificationPrompt: pulumi.decodeInput(
        map['purposeJustificationPrompt'],
        pulumi.decodeString,
      ),
      purposeJustificationRequired: pulumi.decodeInput(
        map['purposeJustificationRequired'],
        pulumi.decodeBool,
      ),
      requires: pulumi.decodeInput(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationPolicyRequire.fromMap,
        ),
      ),
      sessionDuration: pulumi.decodeInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
