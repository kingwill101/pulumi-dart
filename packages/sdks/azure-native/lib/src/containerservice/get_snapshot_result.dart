// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// CreationData to be used to specify the source agent pool resource ID to create this snapshot.
  final CreationDataResponse? creationData,

  /// Whether to use a FIPS-enabled OS.
  final bool? enableFIPS,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The version of Kubernetes.
  final String? kubernetesVersion,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The version of node image.
  final String? nodeImageVersion,

  /// Specifies the OS SKU used by the agent pool. The default is Ubuntu if OSType is Linux. The default is Windows2019 when Kubernetes &lt;= 1.24 or Windows2022 when Kubernetes &gt;= 1.25 if OSType is Windows.
  final String? osSku,

  /// The operating system type. The default is Linux.
  final String? osType,

  /// The type of a snapshot. The default is NodePool.
  final String? snapshotType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The size of the VM.
  final String? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationData': ?creationData?.toMap(),
      'enableFIPS': ?enableFIPS,
      'id': ?id,
      'kubernetesVersion': ?kubernetesVersion,
      'location': ?location,
      'name': ?name,
      'nodeImageVersion': ?nodeImageVersion,
      'osSku': ?osSku,
      'osType': ?osType,
      'snapshotType': ?snapshotType,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationData: pulumi.decodeNullableObject(
        map['creationData'],
        CreationDataResponse.fromMap,
      ),
      enableFIPS: pulumi.decodeOptional(map['enableFIPS'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeImageVersion: pulumi.decodeOptional(
        map['nodeImageVersion'],
        pulumi.decodeString,
      ),
      osSku: pulumi.decodeOptional(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      snapshotType: pulumi.decodeOptional(
        map['snapshotType'],
        pulumi.decodeString,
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
      vmSize: pulumi.decodeOptional(map['vmSize'], pulumi.decodeString),
    );
  }
}
