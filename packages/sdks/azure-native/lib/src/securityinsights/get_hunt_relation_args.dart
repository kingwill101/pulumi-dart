// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_hunt_relation_args_doc}
/// Arguments for getHuntRelation.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_hunt_relation_args_doc}
class const GetHuntRelationArgs({
  /// The hunt id (GUID)
  required final pulumi.Input<String> huntId,

  /// The hunt relation id (GUID)
  required final pulumi.Input<String> huntRelationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'huntId': huntId,
      'huntRelationId': huntRelationId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      huntId: pulumi.decodeInput(map['huntId'], pulumi.decodeString),
      huntRelationId: pulumi.decodeInput(
        map['huntRelationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
