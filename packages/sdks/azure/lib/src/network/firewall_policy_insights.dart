// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_insights_log_analytics_workspace.dart';

class const FirewallPolicyInsights({
  /// The ID of the default Log Analytics Workspace that the Firewalls associated with this Firewall Policy will send their logs to, when there is no location matches in the `logAnalyticsWorkspace`.
  required final pulumi.Input<String> defaultLogAnalyticsWorkspaceId,

  /// Whether the insights functionality is enabled for this Firewall Policy.
  required final pulumi.Input<bool> enabled,

  /// A list of `logAnalyticsWorkspace` block as defined below.
  final pulumi.Input<List<FirewallPolicyInsightsLogAnalyticsWorkspace>?>?
  logAnalyticsWorkspaces,

  /// The log retention period in days.
  final pulumi.Input<int?>? retentionInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLogAnalyticsWorkspaceId': defaultLogAnalyticsWorkspaceId,
      'enabled': enabled,
      'logAnalyticsWorkspaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyInsightsLogAnalyticsWorkspace>,
            List<Map<String, dynamic>>
          >(
            logAnalyticsWorkspaces,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyInsightsLogAnalyticsWorkspace,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retentionInDays': ?retentionInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLogAnalyticsWorkspaceId: pulumi.decodeInput(
        map['defaultLogAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logAnalyticsWorkspaces: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaces'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyInsightsLogAnalyticsWorkspace.fromMap,
        ),
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
