// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_get_alert_processing_rule_by_name_args_doc}
/// Arguments for getAlertProcessingRuleByName.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_get_alert_processing_rule_by_name_args_doc}
class const GetAlertProcessingRuleByNameArgs({
  /// The name of the alert processing rule that needs to be fetched.
  required final pulumi.Input<String> alertProcessingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertProcessingRuleName': alertProcessingRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertProcessingRuleName: pulumi.decodeInput(
        map['alertProcessingRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
