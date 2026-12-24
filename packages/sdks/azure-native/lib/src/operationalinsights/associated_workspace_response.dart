// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The list of Log Analytics workspaces associated with the cluster.
class const AssociatedWorkspaceResponse({
  /// The time of workspace association.
  required final pulumi.Input<String> associateDate,

  /// Associated workspace arm resource id, in the form of: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.OperationalInsights/workspaces/{workspaceName}.
  required final pulumi.Input<String> resourceId,

  /// Associated workspace immutable id.
  required final pulumi.Input<String> workspaceId,

  /// Associated workspace resource name.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associateDate': associateDate,
      'resourceId': resourceId,
      'workspaceId': workspaceId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associateDate: pulumi.decodeInput(
        map['associateDate'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
