// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasewatcher_alert_rule_resource_args_doc}
/// The set of arguments for AlertRuleResource.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_alert_rule_resource_args_doc}
class const AlertRuleResourceArgs({
  /// The resource ID of the alert rule resource.
  required final pulumi.Input<String> alertRuleResourceId,

  /// The alert rule proxy resource name.
  final pulumi.Input<String?>? alertRuleResourceName,

  /// The template ID associated with alert rule resource.
  required final pulumi.Input<String> alertRuleTemplateId,

  /// The alert rule template version.
  required final pulumi.Input<String> alertRuleTemplateVersion,

  /// The properties with which the alert rule resource was created.
  required final pulumi.Input<dynamic> createdWithProperties,

  /// The creation time of the alert rule resource.
  required final pulumi.Input<String> creationTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleResourceId': alertRuleResourceId,
      'alertRuleResourceName': ?alertRuleResourceName,
      'alertRuleTemplateId': alertRuleTemplateId,
      'alertRuleTemplateVersion': alertRuleTemplateVersion,
      'createdWithProperties': createdWithProperties,
      'creationTime': creationTime,
      'resourceGroupName': resourceGroupName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleResourceId: pulumi.decodeInput(
        map['alertRuleResourceId'],
        pulumi.decodeString,
      ),
      alertRuleResourceName: pulumi.decodeOptionalInput(
        map['alertRuleResourceName'],
        pulumi.decodeString,
      ),
      alertRuleTemplateId: pulumi.decodeInput(
        map['alertRuleTemplateId'],
        pulumi.decodeString,
      ),
      alertRuleTemplateVersion: pulumi.decodeInput(
        map['alertRuleTemplateVersion'],
        pulumi.decodeString,
      ),
      createdWithProperties: pulumi.decodeInput(
        map['createdWithProperties'],
        (value) => value,
      ),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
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
