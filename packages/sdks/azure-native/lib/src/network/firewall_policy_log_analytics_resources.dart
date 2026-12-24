// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_log_analytics_workspace.dart';
import 'sub_resource.dart';

/// Log Analytics Resources for Firewall Policy Insights.
class const FirewallPolicyLogAnalyticsResources({
  /// The default workspace Id for Firewall Policy Insights.
  final pulumi.Input<SubResource?>? defaultWorkspaceId,

  /// List of workspaces for Firewall Policy Insights.
  final pulumi.Input<List<FirewallPolicyLogAnalyticsWorkspace>?>? workspaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultWorkspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultWorkspaceId, (value) => value.toMap()),
      'workspaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyLogAnalyticsWorkspace>,
            List<Map<String, dynamic>>
          >(
            workspaces,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyLogAnalyticsWorkspace,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultWorkspaceId: pulumi.decodeOptionalObjectInput(
        map['defaultWorkspaceId'],
        SubResource.fromMap,
      ),
      workspaces: pulumi.decodeOptionalInput(
        map['workspaces'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyLogAnalyticsWorkspace.fromMap,
        ),
      ),
    );
  }
}
