// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_log_analytics_workspace_response.dart';
import 'sub_resource_response.dart';

/// Log Analytics Resources for Firewall Policy Insights.
class const FirewallPolicyLogAnalyticsResourcesResponse({
  /// The default workspace Id for Firewall Policy Insights.
  final pulumi.Input<SubResourceResponse?>? defaultWorkspaceId,

  /// List of workspaces for Firewall Policy Insights.
  final pulumi.Input<List<FirewallPolicyLogAnalyticsWorkspaceResponse>?>?
  workspaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultWorkspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultWorkspaceId, (value) => value.toMap()),
      'workspaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyLogAnalyticsWorkspaceResponse>,
            List<Map<String, dynamic>>
          >(
            workspaces,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyLogAnalyticsWorkspaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultWorkspaceId: pulumi.decodeOptionalObjectInput(
        map['defaultWorkspaceId'],
        SubResourceResponse.fromMap,
      ),
      workspaces: pulumi.decodeOptionalInput(
        map['workspaces'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyLogAnalyticsWorkspaceResponse.fromMap,
        ),
      ),
    );
  }
}
