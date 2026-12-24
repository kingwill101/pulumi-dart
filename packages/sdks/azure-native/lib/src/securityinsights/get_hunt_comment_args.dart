// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_hunt_comment_args_doc}
/// Arguments for getHuntComment.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_hunt_comment_args_doc}
class const GetHuntCommentArgs({
  /// The hunt comment id (GUID)
  required final pulumi.Input<String> huntCommentId,

  /// The hunt id (GUID)
  required final pulumi.Input<String> huntId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'huntCommentId': huntCommentId,
      'huntId': huntId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      huntCommentId: pulumi.decodeInput(
        map['huntCommentId'],
        pulumi.decodeString,
      ),
      huntId: pulumi.decodeInput(map['huntId'], pulumi.decodeString),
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
