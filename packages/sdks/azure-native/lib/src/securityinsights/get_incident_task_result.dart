// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIncidentTask.
class const GetIncidentTaskResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Information on the client (user or application) that made some action
  final ClientInfoResponse? createdBy,

  /// The time the task was created
  final String? createdTimeUtc,

  /// The description of the task
  final String? description,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Information on the client (user or application) that made some action
  final ClientInfoResponse? lastModifiedBy,

  /// The last time the task was updated
  final String? lastModifiedTimeUtc,

  /// The name of the resource
  final String? name,

  /// The status of the task
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The title of the task
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdBy': ?createdBy?.toMap(),
      'createdTimeUtc': ?createdTimeUtc,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'lastModifiedBy': ?lastModifiedBy?.toMap(),
      'lastModifiedTimeUtc': ?lastModifiedTimeUtc,
      'name': ?name,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        ClientInfoResponse.fromMap,
      ),
      createdTimeUtc: pulumi.decodeOptional(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeNullableObject(
        map['lastModifiedBy'],
        ClientInfoResponse.fromMap,
      ),
      lastModifiedTimeUtc: pulumi.decodeOptional(
        map['lastModifiedTimeUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
