// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_get_alert_rule_get_alert_rule_args_doc}
/// Arguments for getAlertRule.
/// {@endtemplate}
/// {@macro pulumi_sentinel_get_alert_rule_get_alert_rule_args_doc}
class const GetAlertRuleArgs({
  /// The ID of the Log Analytics Workspace this Sentinel Alert Rule belongs to.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Sentinel Alert Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
