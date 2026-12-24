// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_policy_actions.dart';

/// Result data returned by getZeroTrustCasbPolicy.
class const GetZeroTrustCasbPolicyResult({
  final String? accountId,

  /// The actions configured for this policy.
  final GetZeroTrustCasbPolicyActions? actions,

  /// When true, the policy applies to all integrations for the account. When false, it applies only to the specified integration_ids.
  final bool? appliesToAllIntegrations,

  /// Timestamp when the policy was created.
  final String? createdAt,

  /// User-set description of what this policy does. Limited to 1000 characters.
  final String? description,

  /// Timestamp when the policy was disabled. Omitted from the response when the policy
  /// is enabled.
  final String? disabledAt,

  /// Display name for the policy configuration. Limited to 255 characters.
  final String? displayName,

  /// Whether the policy is enabled. Derived from disabled*at (enabled when disabled*at is unset).
  final bool? enabled,

  /// The finding type this policy is associated with. Immutable after creation; attempts to change it via update are rejected.
  final String? findingTypeId,

  /// The ID of this resource.
  final String? id,

  /// The integrations this policy applies to.
  final List<String>? integrationIds,

  /// Timestamp of the most recent successful policy invocation. Omitted
  /// from the response when the policy has never been successfully
  /// triggered. Only populated on GET responses; absent on responses from
  /// create/update endpoints.
  final String? lastTriggeredAt,
  final String? policyId,

  /// Timestamp when the policy was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'actions': ?actions?.toMap(),
      'appliesToAllIntegrations': ?appliesToAllIntegrations,
      'createdAt': ?createdAt,
      'description': ?description,
      'disabledAt': ?disabledAt,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'findingTypeId': ?findingTypeId,
      'id': ?id,
      'integrationIds': ?integrationIds,
      'lastTriggeredAt': ?lastTriggeredAt,
      'policyId': ?policyId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      actions: pulumi.decodeNullableObject(
        map['actions'],
        GetZeroTrustCasbPolicyActions.fromMap,
      ),
      appliesToAllIntegrations: pulumi.decodeOptional(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disabledAt: pulumi.decodeOptional(map['disabledAt'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      findingTypeId: pulumi.decodeOptional(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationIds: pulumi.decodeOptional(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastTriggeredAt: pulumi.decodeOptional(
        map['lastTriggeredAt'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
