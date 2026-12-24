// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_issue_attachment_args_doc}
/// The set of arguments for ApiIssueAttachment.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_issue_attachment_args_doc}
class const ApiIssueAttachmentArgs({
  /// API identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> apiId,

  /// Attachment identifier within an Issue. Must be unique in the current Issue.
  final pulumi.Input<String?>? attachmentId,

  /// An HTTP link or Base64-encoded binary data.
  required final pulumi.Input<String> content,

  /// Either 'link' if content is provided via an HTTP link or the MIME type of the Base64-encoded binary data provided in the 'content' property.
  required final pulumi.Input<String> contentFormat,

  /// Issue identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> issueId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Filename by which the binary data will be saved.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'attachmentId': ?attachmentId,
      'content': content,
      'contentFormat': contentFormat,
      'issueId': issueId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentFormat: pulumi.decodeInput(
        map['contentFormat'],
        pulumi.decodeString,
      ),
      issueId: pulumi.decodeInput(map['issueId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
