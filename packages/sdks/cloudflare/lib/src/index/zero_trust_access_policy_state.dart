// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_policy_approval_group.dart';
import 'zero_trust_access_policy_connection_rules.dart';
import 'zero_trust_access_policy_exclude.dart';
import 'zero_trust_access_policy_include.dart';
import 'zero_trust_access_policy_mfa_config.dart';
import 'zero_trust_access_policy_require.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessPolicy resources.
class const ZeroTrustAccessPolicyState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Administrators who can approve a temporary authentication request.
  final pulumi.Input<List<ZeroTrustAccessPolicyApprovalGroup>?>? approvalGroups,

  /// Requires the user to request access from an administrator at the start of each session.
  final pulumi.Input<bool?>? approvalRequired,

  /// The rules that define how users may connect to targets secured by your application.
  final pulumi.Input<ZeroTrustAccessPolicyConnectionRules?>? connectionRules,
  final pulumi.Input<String?>? createdAt,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  final pulumi.Input<String?>? decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  final pulumi.Input<List<ZeroTrustAccessPolicyExclude>?>? excludes,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  final pulumi.Input<List<ZeroTrustAccessPolicyInclude>?>? includes,

  /// Require this application to be served in an isolated browser for users matching this policy. 'Client Web Isolation' must be on for the account in order to use this feature.
  final pulumi.Input<bool?>? isolationRequired,

  /// Configures multi-factor authentication (MFA) settings.
  final pulumi.Input<ZeroTrustAccessPolicyMfaConfig?>? mfaConfig,

  /// The name of the Access policy.
  final pulumi.Input<String?>? name,

  /// The account ID used to resolve policy resources and identity for cross-account WARP authentication. The account must be trusted by the account that owns this policy.
  final pulumi.Input<String?>? policyResolutionAccountId,

  /// A custom message that will appear on the purpose justification screen.
  final pulumi.Input<String?>? purposeJustificationPrompt,

  /// Require users to enter a justification when they log in to the application.
  final pulumi.Input<bool?>? purposeJustificationRequired,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  final pulumi.Input<List<ZeroTrustAccessPolicyRequire>?>? requires,
  final pulumi.Input<bool?>? reusable,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  final pulumi.Input<String?>? sessionDuration,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'approvalGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessPolicyApprovalGroup>,
            List<Map<String, dynamic>>
          >(
            approvalGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessPolicyApprovalGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalRequired': ?approvalRequired,
      'connectionRules':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'decision': ?decision,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessPolicyExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessPolicyExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessPolicyInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessPolicyInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isolationRequired': ?isolationRequired,
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': ?name,
      'policyResolutionAccountId': ?policyResolutionAccountId,
      'purposeJustificationPrompt': ?purposeJustificationPrompt,
      'purposeJustificationRequired': ?purposeJustificationRequired,
      'requires':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessPolicyRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessPolicyRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reusable': ?reusable,
      'sessionDuration': ?sessionDuration,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      approvalGroups: pulumi.decodeOptionalInput(
        map['approvalGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessPolicyApprovalGroup.fromMap,
        ),
      ),
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      connectionRules: pulumi.decodeOptionalObjectInput(
        map['connectionRules'],
        ZeroTrustAccessPolicyConnectionRules.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      decision: pulumi.decodeOptionalInput(
        map['decision'],
        pulumi.decodeString,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessPolicyExclude.fromMap,
        ),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessPolicyInclude.fromMap,
        ),
      ),
      isolationRequired: pulumi.decodeOptionalInput(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        ZeroTrustAccessPolicyMfaConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyResolutionAccountId: pulumi.decodeOptionalInput(
        map['policyResolutionAccountId'],
        pulumi.decodeString,
      ),
      purposeJustificationPrompt: pulumi.decodeOptionalInput(
        map['purposeJustificationPrompt'],
        pulumi.decodeString,
      ),
      purposeJustificationRequired: pulumi.decodeOptionalInput(
        map['purposeJustificationRequired'],
        pulumi.decodeBool,
      ),
      requires: pulumi.decodeOptionalInput(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessPolicyRequire.fromMap,
        ),
      ),
      reusable: pulumi.decodeOptionalInput(map['reusable'], pulumi.decodeBool),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
