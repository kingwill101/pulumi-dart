// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_policy_actions.dart';

/// Input properties used for looking up and filtering ZeroTrustCasbPolicy resources.
class const ZeroTrustCasbPolicyState({
  final pulumi.Input<String?>? accountId,

  /// Actions to execute when this policy is triggered, grouped by action type.
  /// A policy must contain at least one action across all groups and may include
  /// at most one remediation.
  final pulumi.Input<ZeroTrustCasbPolicyActions?>? actions,

  /// When true, the policy applies to all integrations for the account. When false, integrationIds must be provided.
  final pulumi.Input<bool?>? appliesToAllIntegrations,

  /// Timestamp when the policy was created.
  final pulumi.Input<String?>? createdAt,

  /// Optional description of what this policy does.
  final pulumi.Input<String?>? description,

  /// Timestamp when the policy was disabled. Omitted from the response when the policy
  /// is enabled.
  final pulumi.Input<String?>? disabledAt,

  /// Display name for the policy configuration.
  final pulumi.Input<String?>? displayName,

  /// Boolean specifying if the policy is enabled or disabled.
  final pulumi.Input<bool?>? enabled,

  /// The finding type this policy is associated with. All remediation actions must match this finding type.
  final pulumi.Input<String?>? findingTypeId,

  /// The integrations this policy applies to. Required when applies*to*all_integrations is false.
  final pulumi.Input<List<String>?>? integrationIds,

  /// Timestamp of the most recent successful policy invocation. Omitted
  /// from the response when the policy has never been successfully
  /// triggered. Only populated on GET responses; absent on responses from
  /// create/update endpoints.
  final pulumi.Input<String?>? lastTriggeredAt,

  /// Timestamp when the policy was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbPolicyActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'appliesToAllIntegrations': ?appliesToAllIntegrations,
      'createdAt': ?createdAt,
      'description': ?description,
      'disabledAt': ?disabledAt,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'findingTypeId': ?findingTypeId,
      'integrationIds': ?integrationIds,
      'lastTriggeredAt': ?lastTriggeredAt,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        ZeroTrustCasbPolicyActions.fromMap,
      ),
      appliesToAllIntegrations: pulumi.decodeOptionalInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabledAt: pulumi.decodeOptionalInput(
        map['disabledAt'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      findingTypeId: pulumi.decodeOptionalInput(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
      integrationIds: pulumi.decodeOptionalInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastTriggeredAt: pulumi.decodeOptionalInput(
        map['lastTriggeredAt'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
