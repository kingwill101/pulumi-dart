// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Log Analytics Workspace for Firewall Policy Insights.
class const FirewallPolicyLogAnalyticsWorkspaceResponse({
  /// Region to configure the Workspace.
  final pulumi.Input<String?>? region,

  /// The workspace Id for Firewall Policy Insights.
  final pulumi.Input<SubResourceResponse?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'workspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(workspaceId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptionalObjectInput(
        map['workspaceId'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
