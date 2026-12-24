// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_type.dart';

/// {@template pulumi_apimanagement_workspace_group_args_doc}
/// The set of arguments for WorkspaceGroup.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_group_args_doc}
class const WorkspaceGroupArgs({
  /// Group description.
  final pulumi.Input<String?>? description,

  /// Group name.
  required final pulumi.Input<String> displayName,

  /// Identifier of the external groups, this property contains the id of the group from the external identity provider, e.g. for Azure Active Directory `aad://&lt;tenant&gt;.onmicrosoft.com/groups/&lt;group object id&gt;`; otherwise the value is null.
  final pulumi.Input<String?>? externalId,

  /// Group identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? groupId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Group type.
  final pulumi.Input<GroupType?>? type,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'externalId': ?externalId,
      'groupId': ?groupId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'type': ?pulumi.Input.mapOptionalInputValue<GroupType, String>(
        type,
        (value) => value.wireValue,
      ),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(map['type'], GroupType.fromValue),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
