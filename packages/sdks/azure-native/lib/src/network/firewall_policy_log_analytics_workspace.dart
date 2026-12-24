// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Log Analytics Workspace for Firewall Policy Insights.
class const FirewallPolicyLogAnalyticsWorkspace({
  /// Region to configure the Workspace.
  final pulumi.Input<String?>? region,

  /// The workspace Id for Firewall Policy Insights.
  final pulumi.Input<SubResource?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'workspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(workspaceId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptionalObjectInput(
        map['workspaceId'],
        SubResource.fromMap,
      ),
    );
  }
}
