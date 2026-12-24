// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasewatcher_get_alert_rule_resource_args_doc}
/// Arguments for getAlertRuleResource.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_get_alert_rule_resource_args_doc}
class const GetAlertRuleResourceArgs({
  /// The alert rule proxy resource name.
  required final pulumi.Input<String> alertRuleResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleResourceName': alertRuleResourceName,
      'resourceGroupName': resourceGroupName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleResourceName: pulumi.decodeInput(
        map['alertRuleResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      watcherName: pulumi.decodeInput(map['watcherName'], pulumi.decodeString),
    );
  }
}
