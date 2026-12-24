// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_issue_comment_args_doc}
/// The set of arguments for ApiIssueComment.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_issue_comment_args_doc}
class const ApiIssueCommentArgs({
  /// API identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> apiId,

  /// Comment identifier within an Issue. Must be unique in the current Issue.
  final pulumi.Input<String?>? commentId,

  /// Date and time when the comment was created.
  final pulumi.Input<String?>? createdDate,

  /// Issue identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> issueId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Comment text.
  required final pulumi.Input<String> text,

  /// A resource identifier for the user who left the comment.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'commentId': ?commentId,
      'createdDate': ?createdDate,
      'issueId': issueId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'text': text,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      commentId: pulumi.decodeOptionalInput(
        map['commentId'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      issueId: pulumi.decodeInput(map['issueId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
