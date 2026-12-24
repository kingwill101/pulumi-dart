// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_rule_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_cdn_rule_args_doc}
class RuleArgs {
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  final pulumi.Input<List<dynamic>?>? actions;

  /// A list of conditions that must be matched for the actions to be executed
  final pulumi.Input<List<dynamic>?>? conditions;

  /// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  final pulumi.Input<dynamic>? matchProcessingBehavior;

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  final pulumi.Input<int?>? order;

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  final pulumi.Input<String> profileName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Name of the delivery rule which is unique within the endpoint.
  final pulumi.Input<String?>? ruleName;

  /// Name of the rule set under the profile which is unique globally.
  final pulumi.Input<String> ruleSetName;

  /// Creates a new [RuleArgs].
  /// [actions] A list of actions that are executed when all the conditions of a rule are satisfied.
  /// [conditions] A list of conditions that must be matched for the actions to be executed
  /// [matchProcessingBehavior] If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  /// [order] The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  /// [profileName] Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [ruleName] Name of the delivery rule which is unique within the endpoint.
  /// [ruleSetName] Name of the rule set under the profile which is unique globally.
  new({
    this.actions,
    this.conditions,
    pulumi.Input<dynamic>? matchProcessingBehavior,
    this.order,
    required this.profileName,
    required this.resourceGroupName,
    this.ruleName,
    required this.ruleSetName,
  }) : matchProcessingBehavior =
           matchProcessingBehavior ?? pulumi.Input.fromValue('Continue');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'conditions': ?conditions,
      'matchProcessingBehavior': ?matchProcessingBehavior,
      'order': ?order,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'ruleSetName': ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      matchProcessingBehavior: pulumi.decodeOptionalInput(
        map['matchProcessingBehavior'],
        (value) => value,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeInput(map['ruleSetName'], pulumi.decodeString),
    );
  }
}
