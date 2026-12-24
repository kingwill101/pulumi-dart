// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIncidentComment.
class const GetIncidentCommentResult({
  /// Describes the client that created the comment
  final ClientInfoResponse? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the comment was created
  final String? createdTimeUtc,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The time the comment was updated
  final String? lastModifiedTimeUtc,

  /// The comment message
  final String? message,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'createdTimeUtc': ?createdTimeUtc,
      'etag': ?etag,
      'id': ?id,
      'lastModifiedTimeUtc': ?lastModifiedTimeUtc,
      'message': ?message,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeNullableObject(
        map['author'],
        ClientInfoResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimeUtc: pulumi.decodeOptional(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedTimeUtc: pulumi.decodeOptional(
        map['lastModifiedTimeUtc'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
