// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_action_rule_by_name_args_doc}
/// The set of arguments for ActionRuleByName.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_action_rule_by_name_args_doc}
class const ActionRuleByNameArgs({
  /// The name of action rule that needs to be created/updated
  final pulumi.Input<String?>? actionRuleName,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// action rule properties
  final pulumi.Input<dynamic>? properties,

  /// Resource group name where the resource is created.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRuleName': ?actionRuleName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRuleName: pulumi.decodeOptionalInput(
        map['actionRuleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
