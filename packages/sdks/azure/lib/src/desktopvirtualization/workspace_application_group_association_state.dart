// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceApplicationGroupAssociation resources.
class const WorkspaceApplicationGroupAssociationState({
  /// The resource ID for the Virtual Desktop Application Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationGroupId,

  /// The resource ID for the Virtual Desktop Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupId': ?applicationGroupId,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupId: pulumi.decodeOptionalInput(
        map['applicationGroupId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
