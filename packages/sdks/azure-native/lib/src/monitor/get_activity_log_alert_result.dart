// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_list_response.dart';
import 'alert_rule_all_of_condition_response.dart';

/// Result data returned by getActivityLogAlert.
class GetActivityLogAlertResult {
  /// The actions that will activate when the condition is met.
  final ActionListResponse? actions;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The condition that will cause this alert to activate.
  final AlertRuleAllOfConditionResponse? condition;

  /// A description of this Activity Log Alert rule.
  final String? description;

  /// Indicates whether this Activity Log Alert rule is enabled. If an Activity Log Alert rule is not enabled, then none of its actions will be activated.
  final bool? enabled;

  /// The resource Id.
  final String? id;

  /// The location of the resource. Azure Activity Log Alert rules are supported on Global, West Europe and North Europe regions.
  final String? location;

  /// The name of the resource.
  final String? name;

  /// A list of resource IDs that will be used as prefixes. The alert will only apply to Activity Log events with resource IDs that fall under one of these prefixes. This list must include at least one item.
  final List<String>? scopes;

  /// The tags of the resource.
  final Map<String, String>? tags;

  /// The type of the resource.
  final String? type;

  /// Creates a new [GetActivityLogAlertResult].
  /// [actions] The actions that will activate when the condition is met.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [condition] The condition that will cause this alert to activate.
  /// [description] A description of this Activity Log Alert rule.
  /// [enabled] Indicates whether this Activity Log Alert rule is enabled. If an Activity Log Alert rule is not enabled, then none of its actions will be activated.
  /// [id] The resource Id.
  /// [location] The location of the resource. Azure Activity Log Alert rules are supported on Global, West Europe and North Europe regions.
  /// [name] The name of the resource.
  /// [scopes] A list of resource IDs that will be used as prefixes. The alert will only apply to Activity Log events with resource IDs that fall under one of these prefixes. This list must include at least one item.
  /// [tags] The tags of the resource.
  /// [type] The type of the resource.
  new({
    this.actions,
    this.azureApiVersion,
    this.condition,
    this.description,
    bool? enabled,
    this.id,
    String? location,
    this.name,
    this.scopes,
    this.tags,
    this.type,
  }) : enabled = enabled ?? true,
       location = location ?? 'global';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'condition': ?condition?.toMap(),
      'description': ?description,
      'enabled': ?enabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'scopes': ?scopes,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeNullableObject(
        map['actions'],
        ActionListResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeNullableObject(
        map['condition'],
        AlertRuleAllOfConditionResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
