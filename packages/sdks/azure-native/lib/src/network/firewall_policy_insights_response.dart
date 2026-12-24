// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_log_analytics_resources_response.dart';

/// Firewall Policy Insights.
class const FirewallPolicyInsightsResponse({
  /// A flag to indicate if the insights are enabled on the policy.
  final pulumi.Input<bool?>? isEnabled,

  /// Workspaces needed to configure the Firewall Policy Insights.
  final pulumi.Input<FirewallPolicyLogAnalyticsResourcesResponse?>?
  logAnalyticsResources,

  /// Number of days the insights should be enabled on the policy.
  final pulumi.Input<int?>? retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEnabled': ?isEnabled,
      'logAnalyticsResources':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyLogAnalyticsResourcesResponse,
            Map<String, dynamic>
          >(logAnalyticsResources, (value) => value.toMap()),
      'retentionDays': ?retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      logAnalyticsResources: pulumi.decodeOptionalObjectInput(
        map['logAnalyticsResources'],
        FirewallPolicyLogAnalyticsResourcesResponse.fromMap,
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
