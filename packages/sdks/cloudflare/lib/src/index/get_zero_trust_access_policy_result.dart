// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policy_approval_group.dart';
import 'get_zero_trust_access_policy_connection_rules.dart';
import 'get_zero_trust_access_policy_exclude.dart';
import 'get_zero_trust_access_policy_include.dart';
import 'get_zero_trust_access_policy_mfa_config.dart';
import 'get_zero_trust_access_policy_require.dart';

/// Result data returned by getZeroTrustAccessPolicy.
class const GetZeroTrustAccessPolicyResult({
  /// Identifier.
  final String? accountId,

  /// Number of access applications currently using this policy.
  final int? appCount,

  /// Administrators who can approve a temporary authentication request.
  final List<GetZeroTrustAccessPolicyApprovalGroup>? approvalGroups,

  /// Requires the user to request access from an administrator at the start of each session.
  final bool? approvalRequired,

  /// The rules that define how users may connect to targets secured by your application.
  final GetZeroTrustAccessPolicyConnectionRules? connectionRules,
  final String? createdAt,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  final String? decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  final List<GetZeroTrustAccessPolicyExclude>? excludes,

  /// The UUID of the policy
  final String? id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  final List<GetZeroTrustAccessPolicyInclude>? includes,

  /// Require this application to be served in an isolated browser for users matching this policy. 'Client Web Isolation' must be on for the account in order to use this feature.
  final bool? isolationRequired,

  /// Configures multi-factor authentication (MFA) settings.
  final GetZeroTrustAccessPolicyMfaConfig? mfaConfig,

  /// The name of the Access policy.
  final String? name,

  /// The UUID of the policy
  final String? policyId,

  /// The account ID used to resolve policy resources and identity for cross-account WARP authentication. The account must be trusted by the account that owns this policy.
  final String? policyResolutionAccountId,

  /// A custom message that will appear on the purpose justification screen.
  final String? purposeJustificationPrompt,

  /// Require users to enter a justification when they log in to the application.
  final bool? purposeJustificationRequired,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  final List<GetZeroTrustAccessPolicyRequire>? requires,
  final bool? reusable,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  final String? sessionDuration,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appCount': ?appCount,
      'approvalGroups': ?switch (approvalGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessPolicyApprovalGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'approvalRequired': ?approvalRequired,
      'connectionRules': ?connectionRules?.toMap(),
      'createdAt': ?createdAt,
      'decision': ?decision,
      'excludes': ?switch (excludes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessPolicyExclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'includes': ?switch (includes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessPolicyInclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isolationRequired': ?isolationRequired,
      'mfaConfig': ?mfaConfig?.toMap(),
      'name': ?name,
      'policyId': ?policyId,
      'policyResolutionAccountId': ?policyResolutionAccountId,
      'purposeJustificationPrompt': ?purposeJustificationPrompt,
      'purposeJustificationRequired': ?purposeJustificationRequired,
      'requires': ?switch (requires) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessPolicyRequire,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reusable': ?reusable,
      'sessionDuration': ?sessionDuration,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appCount: pulumi.decodeOptional(map['appCount'], pulumi.decodeInt),
      approvalGroups: pulumi.decodeOptional(
        map['approvalGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPolicyApprovalGroup.fromMap,
        ),
      ),
      approvalRequired: pulumi.decodeOptional(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      connectionRules: pulumi.decodeNullableObject(
        map['connectionRules'],
        GetZeroTrustAccessPolicyConnectionRules.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      decision: pulumi.decodeOptional(map['decision'], pulumi.decodeString),
      excludes: pulumi.decodeOptional(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPolicyExclude.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includes: pulumi.decodeOptional(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPolicyInclude.fromMap,
        ),
      ),
      isolationRequired: pulumi.decodeOptional(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
      mfaConfig: pulumi.decodeNullableObject(
        map['mfaConfig'],
        GetZeroTrustAccessPolicyMfaConfig.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      policyResolutionAccountId: pulumi.decodeOptional(
        map['policyResolutionAccountId'],
        pulumi.decodeString,
      ),
      purposeJustificationPrompt: pulumi.decodeOptional(
        map['purposeJustificationPrompt'],
        pulumi.decodeString,
      ),
      purposeJustificationRequired: pulumi.decodeOptional(
        map['purposeJustificationRequired'],
        pulumi.decodeBool,
      ),
      requires: pulumi.decodeOptional(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessPolicyRequire.fromMap,
        ),
      ),
      reusable: pulumi.decodeOptional(map['reusable'], pulumi.decodeBool),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
