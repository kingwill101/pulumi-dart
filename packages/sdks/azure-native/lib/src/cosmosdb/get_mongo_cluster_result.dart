// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_spec_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMongoCluster.
class const GetMongoClusterResult({
  /// The administrator's login for the mongo cluster.
  final String? administratorLogin,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A status of the mongo cluster.
  final String? clusterStatus,

  /// The default mongo connection string for the cluster.
  final String? connectionString,

  /// Earliest restore timestamp in UTC ISO8601 format.
  final String? earliestRestoreTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The list of node group specs in the cluster.
  final List<NodeGroupSpecResponse>? nodeGroupSpecs,

  /// A provisioning state of the mongo cluster.
  final String? provisioningState,

  /// The Mongo DB server version. Defaults to the latest available version if not specified.
  final String? serverVersion,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'azureApiVersion': ?azureApiVersion,
      'clusterStatus': ?clusterStatus,
      'connectionString': ?connectionString,
      'earliestRestoreTime': ?earliestRestoreTime,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'nodeGroupSpecs': ?switch (nodeGroupSpecs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NodeGroupSpecResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'serverVersion': ?serverVersion,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterStatus: pulumi.decodeOptional(
        map['clusterStatus'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      earliestRestoreTime: pulumi.decodeOptional(
        map['earliestRestoreTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeGroupSpecs: pulumi.decodeOptional(
        map['nodeGroupSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, NodeGroupSpecResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeOptional(
        map['serverVersion'],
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
    );
  }
}
