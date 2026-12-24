// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getHuntRelation.
class const GetHuntRelationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// List of labels relevant to this hunt
  final List<String>? labels,

  /// The name of the resource
  final String? name,

  /// The id of the related resource
  final String? relatedResourceId,

  /// The resource that the relation is related to
  final String? relatedResourceKind,

  /// The name of the related resource
  final String? relatedResourceName,

  /// The type of the hunt relation
  final String? relationType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'relatedResourceId': ?relatedResourceId,
      'relatedResourceKind': ?relatedResourceKind,
      'relatedResourceName': ?relatedResourceName,
      'relationType': ?relationType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      relatedResourceId: pulumi.decodeOptional(
        map['relatedResourceId'],
        pulumi.decodeString,
      ),
      relatedResourceKind: pulumi.decodeOptional(
        map['relatedResourceKind'],
        pulumi.decodeString,
      ),
      relatedResourceName: pulumi.decodeOptional(
        map['relatedResourceName'],
        pulumi.decodeString,
      ),
      relationType: pulumi.decodeOptional(
        map['relationType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
