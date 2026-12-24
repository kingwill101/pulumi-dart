// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getRule.
class GetRuleResult {
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  final List<dynamic>? actions;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// A list of conditions that must be matched for the actions to be executed
  final List<dynamic>? conditions;
  final String? deploymentStatus;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  final String? matchProcessingBehavior;

  /// The name of the resource
  final String? name;

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  final int? order;

  /// Provisioning status
  final String? provisioningState;

  /// The name of the rule set containing the rule.
  final String? ruleSetName;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetRuleResult].
  /// [actions] A list of actions that are executed when all the conditions of a rule are satisfied.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [conditions] A list of conditions that must be matched for the actions to be executed
  /// [deploymentStatus] Optional.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [matchProcessingBehavior] If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  /// [name] The name of the resource
  /// [order] The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  /// [provisioningState] Provisioning status
  /// [ruleSetName] The name of the rule set containing the rule.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.actions,
    this.azureApiVersion,
    this.conditions,
    this.deploymentStatus,
    this.id,
    String? matchProcessingBehavior,
    this.name,
    this.order,
    this.provisioningState,
    this.ruleSetName,
    this.systemData,
    this.type,
  }) : matchProcessingBehavior = matchProcessingBehavior ?? 'Continue';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'azureApiVersion': ?azureApiVersion,
      'conditions': ?conditions,
      'deploymentStatus': ?deploymentStatus,
      'id': ?id,
      'matchProcessingBehavior': ?matchProcessingBehavior,
      'name': ?name,
      'order': ?order,
      'provisioningState': ?provisioningState,
      'ruleSetName': ?ruleSetName,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchProcessingBehavior: pulumi.decodeOptional(
        map['matchProcessingBehavior'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeOptional(
        map['ruleSetName'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
