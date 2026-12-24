// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_api_issue_comment_args_doc}
/// Arguments for getApiIssueComment.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_api_issue_comment_args_doc}
class const GetApiIssueCommentArgs({
  /// API identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> apiId,

  /// Comment identifier within an Issue. Must be unique in the current Issue.
  required final pulumi.Input<String> commentId,

  /// Issue identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> issueId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'commentId': commentId,
      'issueId': issueId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      commentId: pulumi.decodeInput(map['commentId'], pulumi.decodeString),
      issueId: pulumi.decodeInput(map['issueId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
