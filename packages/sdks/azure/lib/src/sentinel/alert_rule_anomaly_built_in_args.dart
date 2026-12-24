// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_alert_rule_anomaly_built_in_alert_rule_anomaly_built_in_args_doc}
/// The set of arguments for AlertRuleAnomalyBuiltIn.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_anomaly_built_in_alert_rule_anomaly_built_in_args_doc}
class const AlertRuleAnomalyBuiltInArgs({
  /// The Display Name of the built-in Anomaly Alert Rule.
  ///
  /// &gt; **Note:** One of `name` or `displayName` block must be specified.
  final pulumi.Input<String?>? displayName,

  /// Should the Built-in Anomaly Alert Rule be enabled?
  required final pulumi.Input<bool> enabled,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Built-in Anomaly Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// mode of the Built-in Anomaly Alert Rule. Possible Values are `Production` and `Flighting`.
  required final pulumi.Input<String> mode,

  /// The Name of the built-in Anomaly Alert Rule.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'enabled': enabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'mode': mode,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
