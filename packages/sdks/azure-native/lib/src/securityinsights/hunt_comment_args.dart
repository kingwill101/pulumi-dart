// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_hunt_comment_args_doc}
/// The set of arguments for HuntComment.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_hunt_comment_args_doc}
class const HuntCommentArgs({
  /// The hunt comment id (GUID)
  final pulumi.Input<String?>? huntCommentId,

  /// The hunt id (GUID)
  required final pulumi.Input<String> huntId,

  /// The message for the comment
  required final pulumi.Input<String> message,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'huntCommentId': ?huntCommentId,
      'huntId': huntId,
      'message': message,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      huntCommentId: pulumi.decodeOptionalInput(
        map['huntCommentId'],
        pulumi.decodeString,
      ),
      huntId: pulumi.decodeInput(map['huntId'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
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
