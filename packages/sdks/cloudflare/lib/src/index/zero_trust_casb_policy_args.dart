// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_policy_actions.dart';

/// {@template pulumi_index_zero_trust_casb_policy_zero_trust_casb_policy_args_doc}
/// The set of arguments for ZeroTrustCasbPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_casb_policy_zero_trust_casb_policy_args_doc}
class const ZeroTrustCasbPolicyArgs({
  required final pulumi.Input<String> accountId,

  /// Actions to execute when this policy is triggered, grouped by action type.
  /// A policy must contain at least one action across all groups and may include
  /// at most one remediation.
  required final pulumi.Input<ZeroTrustCasbPolicyActions> actions,

  /// When true, the policy applies to all integrations for the account. When false, integrationIds must be provided.
  required final pulumi.Input<bool> appliesToAllIntegrations,

  /// Optional description of what this policy does.
  final pulumi.Input<String?>? description,

  /// Display name for the policy configuration.
  required final pulumi.Input<String> displayName,

  /// Boolean specifying if the policy is enabled or disabled.
  required final pulumi.Input<bool> enabled,

  /// The finding type this policy is associated with. All remediation actions must match this finding type.
  required final pulumi.Input<String> findingTypeId,

  /// The integrations this policy applies to. Required when applies*to*all_integrations is false.
  final pulumi.Input<List<String>?>? integrationIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'actions':
          pulumi.Input.mapInputValue<
            ZeroTrustCasbPolicyActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'appliesToAllIntegrations': appliesToAllIntegrations,
      'description': ?description,
      'displayName': displayName,
      'enabled': enabled,
      'findingTypeId': findingTypeId,
      'integrationIds': ?integrationIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      actions: pulumi.decodeObjectInput(
        map['actions'],
        ZeroTrustCasbPolicyActions.fromMap,
      ),
      appliesToAllIntegrations: pulumi.decodeInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      findingTypeId: pulumi.decodeInput(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
      integrationIds: pulumi.decodeOptionalInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
