// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_status_entity_response.dart';
import 'sccluster_spec_entity_response.dart';
import 'scmetadata_entity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOrganizationClusterById.
class const GetOrganizationClusterByIdResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Type of cluster
  final String? kind,

  /// Metadata of the record
  final SCMetadataEntityResponse? metadata,

  /// The name of the resource
  final String? name,

  /// Specification of the cluster
  final SCClusterSpecEntityResponse? spec,

  /// Specification of the cluster status
  final ClusterStatusEntityResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'spec': ?spec?.toMap(),
      'status': ?status?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        SCMetadataEntityResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      spec: pulumi.decodeNullableObject(
        map['spec'],
        SCClusterSpecEntityResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ClusterStatusEntityResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
