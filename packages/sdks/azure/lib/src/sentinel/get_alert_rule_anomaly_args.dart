// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_get_alert_rule_anomaly_get_alert_rule_anomaly_args_doc}
/// Arguments for getAlertRuleAnomaly.
/// {@endtemplate}
/// {@macro pulumi_sentinel_get_alert_rule_anomaly_get_alert_rule_anomaly_args_doc}
class const GetAlertRuleAnomalyArgs({
  /// The display name of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  ///
  /// &gt; **Note:** One of `name` or `displayName` must be specified.
  final pulumi.Input<String?>? displayName,

  /// The ID of the Log Analytics Workspace.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The guid of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
