// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_scheduled_query_rules_alert_get_scheduled_query_rules_alert_args_doc}
/// Arguments for getScheduledQueryRulesAlert.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_scheduled_query_rules_alert_get_scheduled_query_rules_alert_args_doc}
class const GetScheduledQueryRulesAlertArgs({
  /// Specifies the name of the scheduled query rule.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group where the scheduled query rule is located.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
