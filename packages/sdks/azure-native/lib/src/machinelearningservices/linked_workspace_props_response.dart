// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LinkedWorkspace specific properties.
class const LinkedWorkspacePropsResponse({
  /// ResourceId of the link target of the linked workspace.
  final pulumi.Input<String?>? linkedWorkspaceResourceId,

  /// ResourceId of the user assigned identity for the linked workspace.
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedWorkspaceResourceId': ?linkedWorkspaceResourceId,
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedWorkspaceResourceId: pulumi.decodeOptionalInput(
        map['linkedWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
