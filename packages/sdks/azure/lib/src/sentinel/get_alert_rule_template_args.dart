// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_get_alert_rule_template_get_alert_rule_template_args_doc}
/// Arguments for getAlertRuleTemplate.
/// {@endtemplate}
/// {@macro pulumi_sentinel_get_alert_rule_template_get_alert_rule_template_args_doc}
class const GetAlertRuleTemplateArgs({
  /// The display name of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  ///
  /// &gt; **Note:** As `displayName` is not unique, errors may occur when there are multiple Sentinel Alert Rule Template with same `displayName`.
  final pulumi.Input<String?>? displayName,

  /// The ID of the Log Analytics Workspace.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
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
