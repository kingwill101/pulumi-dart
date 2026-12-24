// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policies_result_approval_group.dart';
import 'get_zero_trust_access_policies_result_connection_rules.dart';
import 'get_zero_trust_access_policies_result_exclude.dart';
import 'get_zero_trust_access_policies_result_include.dart';
import 'get_zero_trust_access_policies_result_mfa_config.dart';
import 'get_zero_trust_access_policies_result_require.dart';

class const GetZeroTrustAccessPoliciesResult({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Number of access applications currently using this policy.
  required final pulumi.Input<int> appCount,

  /// Administrators who can approve a temporary authentication request.
  required final pulumi.Input<
    List<GetZeroTrustAccessPoliciesResultApprovalGroup>
  >
  approvalGroups,

  /// Requires the user to request access from an administrator at the start of each session.
  required final pulumi.Input<bool> approvalRequired,

  /// The rules that define how users may connect to targets secured by your application.
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultConnectionRules>
  connectionRules,
  required final pulumi.Input<String> createdAt,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  required final pulumi.Input<String> decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  required final pulumi.Input<List<GetZeroTrustAccessPoliciesResultExclude>>
  excludes,

  /// The UUID of the policy
  required final pulumi.Input<String> id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<List<GetZeroTrustAccessPoliciesResultInclude>>
  includes,

  /// Require this application to be served in an isolated browser for users matching this policy. 'Client Web Isolation' must be on for the account in order to use this feature.
  required final pulumi.Input<bool> isolationRequired,

  /// Configures multi-factor authentication (MFA) settings.
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultMfaConfig>
  mfaConfig,

  /// The name of the Access policy.
  required final pulumi.Input<String> name,

  /// The account ID used to resolve policy resources and identity for cross-account WARP authentication. The account must be trusted by the account that owns this policy.
  required final pulumi.Input<String> policyResolutionAccountId,

  /// A custom message that will appear on the purpose justification screen.
  required final pulumi.Input<String> purposeJustificationPrompt,

  /// Require users to enter a justification when they log in to the application.
  required final pulumi.Input<bool> purposeJustificationRequired,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  required final pulumi.Input<List<GetZeroTrustAccessPoliciesResultRequire>>
  requires,
  required final pulumi.Input<bool> reusable,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  required final pulumi.Input<String> sessionDuration,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appCount': appCount,
      'approvalGroups':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessPoliciesResultApprovalGroup>,
            List<Map<String, dynamic>>
          >(
            approvalGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessPoliciesResultApprovalGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalRequired': approvalRequired,
      'connectionRules':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'createdAt': createdAt,
      'decision': decision,
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessPoliciesResultExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessPoliciesResultExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'includes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessPoliciesResultInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessPoliciesResultInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isolationRequired': isolationRequired,
      'mfaConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': name,
      'policyResolutionAccountId': policyResolutionAccountId,
      'purposeJustificationPrompt': purposeJustificationPrompt,
      'purposeJustificationRequired': purposeJustificationRequired,
      'requires':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessPoliciesResultRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessPoliciesResultRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reusable': reusable,
      'sessionDuration': sessionDuration,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appCount: pulumi.decodeInput(map['appCount'], pulumi.decodeInt),
      approvalGroups: pulumi.decodeInput(
        map['approvalGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPoliciesResultApprovalGroup.fromMap,
        ),
      ),
      approvalRequired: pulumi.decodeInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      connectionRules: pulumi.decodeObjectInput(
        map['connectionRules'],
        GetZeroTrustAccessPoliciesResultConnectionRules.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      decision: pulumi.decodeInput(map['decision'], pulumi.decodeString),
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPoliciesResultExclude.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPoliciesResultInclude.fromMap,
        ),
      ),
      isolationRequired: pulumi.decodeInput(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
      mfaConfig: pulumi.decodeObjectInput(
        map['mfaConfig'],
        GetZeroTrustAccessPoliciesResultMfaConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyResolutionAccountId: pulumi.decodeInput(
        map['policyResolutionAccountId'],
        pulumi.decodeString,
      ),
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
          GetZeroTrustAccessPoliciesResultRequire.fromMap,
        ),
      ),
      reusable: pulumi.decodeInput(map['reusable'], pulumi.decodeBool),
      sessionDuration: pulumi.decodeInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
