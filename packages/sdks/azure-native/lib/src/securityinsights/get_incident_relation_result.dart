// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getIncidentRelation.
class const GetIncidentRelationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource ID of the related resource
  final String? relatedResourceId,

  /// The resource kind of the related resource
  final String? relatedResourceKind,

  /// The name of the related resource
  final String? relatedResourceName,

  /// The resource type of the related resource
  final String? relatedResourceType,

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
      'name': ?name,
      'relatedResourceId': ?relatedResourceId,
      'relatedResourceKind': ?relatedResourceKind,
      'relatedResourceName': ?relatedResourceName,
      'relatedResourceType': ?relatedResourceType,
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
      relatedResourceType: pulumi.decodeOptional(
        map['relatedResourceType'],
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
