// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiIssueComment.
class const GetApiIssueCommentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Date and time when the comment was created.
  final String? createdDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Comment text.
  final String? text,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A resource identifier for the user who left the comment.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'id': ?id,
      'name': ?name,
      'text': ?text,
      'type': ?type,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      text: pulumi.decodeOptional(map['text'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
