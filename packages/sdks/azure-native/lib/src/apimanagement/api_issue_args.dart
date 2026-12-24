// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_issue_args_doc}
/// The set of arguments for ApiIssue.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_issue_args_doc}
class const ApiIssueArgs({
  /// A resource identifier for the API the issue was created for.
  required final pulumi.Input<String> apiId,

  /// Date and time when the issue was created.
  final pulumi.Input<String?>? createdDate,

  /// Text describing the issue.
  required final pulumi.Input<String> description,

  /// Issue identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? issueId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Status of the issue.
  final pulumi.Input<dynamic>? state,

  /// The issue title.
  required final pulumi.Input<String> title,

  /// A resource identifier for the user created the issue.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'createdDate': ?createdDate,
      'description': description,
      'issueId': ?issueId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'state': ?state,
      'title': title,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      issueId: pulumi.decodeOptionalInput(map['issueId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
