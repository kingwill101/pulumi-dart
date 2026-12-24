// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_policies_result_actions.dart';

class const GetZeroTrustCasbPoliciesResult({
  /// The actions configured for this policy.
  required final pulumi.Input<GetZeroTrustCasbPoliciesResultActions> actions,

  /// When true, the policy applies to all integrations for the account. When false, it applies only to the specified integration_ids.
  required final pulumi.Input<bool> appliesToAllIntegrations,

  /// Timestamp when the policy was created.
  required final pulumi.Input<String> createdAt,

  /// User-set description of what this policy does. Limited to 1000 characters.
  required final pulumi.Input<String> description,

  /// Timestamp when the policy was disabled. Omitted from the response when the policy
  /// is enabled.
  required final pulumi.Input<String> disabledAt,

  /// Display name for the policy configuration. Limited to 255 characters.
  required final pulumi.Input<String> displayName,

  /// Whether the policy is enabled. Derived from disabled*at (enabled when disabled*at is unset).
  required final pulumi.Input<bool> enabled,

  /// The finding type this policy is associated with. Immutable after creation; attempts to change it via update are rejected.
  required final pulumi.Input<String> findingTypeId,

  /// Unique identifier for the policy configuration.
  required final pulumi.Input<String> id,

  /// The integrations this policy applies to.
  required final pulumi.Input<List<String>> integrationIds,

  /// Timestamp of the most recent successful policy invocation. Omitted
  /// from the response when the policy has never been successfully
  /// triggered. Only populated on GET responses; absent on responses from
  /// create/update endpoints.
  required final pulumi.Input<String> lastTriggeredAt,

  /// Timestamp when the policy was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            GetZeroTrustCasbPoliciesResultActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'appliesToAllIntegrations': appliesToAllIntegrations,
      'createdAt': createdAt,
      'description': description,
      'disabledAt': disabledAt,
      'displayName': displayName,
      'enabled': enabled,
      'findingTypeId': findingTypeId,
      'id': id,
      'integrationIds': integrationIds,
      'lastTriggeredAt': lastTriggeredAt,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        GetZeroTrustCasbPoliciesResultActions.fromMap,
      ),
      appliesToAllIntegrations: pulumi.decodeInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disabledAt: pulumi.decodeInput(map['disabledAt'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      findingTypeId: pulumi.decodeInput(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      integrationIds: pulumi.decodeInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastTriggeredAt: pulumi.decodeInput(
        map['lastTriggeredAt'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
