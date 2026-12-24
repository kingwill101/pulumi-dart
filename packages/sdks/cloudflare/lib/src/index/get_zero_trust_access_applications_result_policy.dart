// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_policy_approval_group.dart';
import 'get_zero_trust_access_applications_result_policy_connection_rules.dart';
import 'get_zero_trust_access_applications_result_policy_exclude.dart';
import 'get_zero_trust_access_applications_result_policy_include.dart';
import 'get_zero_trust_access_applications_result_policy_mfa_config.dart';
import 'get_zero_trust_access_applications_result_policy_require.dart';

class const GetZeroTrustAccessApplicationsResultPolicy({
  /// Administrators who can approve a temporary authentication request.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultPolicyApprovalGroup>
  >
  approvalGroups,

  /// Requires the user to request access from an administrator at the start of each session.
  required final pulumi.Input<bool> approvalRequired,

  /// The rules that define how users may connect to the targets secured by your application.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyConnectionRules
  >
  connectionRules,
  required final pulumi.Input<String> createdAt,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  required final pulumi.Input<String> decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultPolicyExclude>
  >
  excludes,

  /// The UUID of the policy
  required final pulumi.Input<String> id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultPolicyInclude>
  >
  includes,

  /// Require this application to be served in an isolated browser for users matching this policy. 'Client Web Isolation' must be on for the account in order to use this feature.
  required final pulumi.Input<bool> isolationRequired,

  /// Configures multi-factor authentication (MFA) settings for this policy. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyMfaConfig
  >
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
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultPolicyRequire>
  >
  requires,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  required final pulumi.Input<String> sessionDuration,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalGroups':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultPolicyApprovalGroup>,
            List<Map<String, dynamic>>
          >(
            approvalGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultPolicyApprovalGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalRequired': approvalRequired,
      'connectionRules':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'createdAt': createdAt,
      'decision': decision,
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultPolicyExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultPolicyExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'includes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultPolicyInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultPolicyInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isolationRequired': isolationRequired,
      'mfaConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': name,
      'precedence': precedence,
      'purposeJustificationPrompt': purposeJustificationPrompt,
      'purposeJustificationRequired': purposeJustificationRequired,
      'requires':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultPolicyRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultPolicyRequire,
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
          GetZeroTrustAccessApplicationsResultPolicyApprovalGroup.fromMap,
        ),
      ),
      approvalRequired: pulumi.decodeInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      connectionRules: pulumi.decodeObjectInput(
        map['connectionRules'],
        GetZeroTrustAccessApplicationsResultPolicyConnectionRules.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      decision: pulumi.decodeInput(map['decision'], pulumi.decodeString),
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultPolicyExclude.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultPolicyInclude.fromMap,
        ),
      ),
      isolationRequired: pulumi.decodeInput(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
      mfaConfig: pulumi.decodeObjectInput(
        map['mfaConfig'],
        GetZeroTrustAccessApplicationsResultPolicyMfaConfig.fromMap,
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
          GetZeroTrustAccessApplicationsResultPolicyRequire.fromMap,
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
