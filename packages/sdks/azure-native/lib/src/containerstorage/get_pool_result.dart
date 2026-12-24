// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_response.dart';
import 'pool_type_response.dart';
import 'resource_operational_status_response.dart';
import 'resources_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPool.
class const GetPoolResult({
  /// List of resources that should have access to the pool. Typically ARM references to AKS clusters or ACI Container Groups. For local and standard this must be a single reference. For ElasticSAN there can be many.
  final List<AssignmentResponse>? assignments,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Type of the Pool: ephemeralDisk, azureDisk, or elasticsan.
  final PoolTypeResponse? poolType,

  /// The status of the last operation.
  final String? provisioningState,

  /// ReclaimPolicy defines what happens to the backend storage when StoragePool is deleted
  final String? reclaimPolicy,

  /// Resources represent the resources the pool should have.
  final ResourcesResponse? resources,

  /// The operational status of the resource
  final ResourceOperationalStatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// List of availability zones that resources can be created in.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignments': ?switch (assignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AssignmentResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'poolType': ?poolType?.toMap(),
      'provisioningState': ?provisioningState,
      'reclaimPolicy': ?reclaimPolicy,
      'resources': ?resources?.toMap(),
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignments: pulumi.decodeOptional(
        map['assignments'],
        (value) => pulumi.decodeObjectList(value, AssignmentResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      poolType: pulumi.decodeNullableObject(
        map['poolType'],
        PoolTypeResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reclaimPolicy: pulumi.decodeOptional(
        map['reclaimPolicy'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeNullableObject(
        map['resources'],
        ResourcesResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceOperationalStatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
