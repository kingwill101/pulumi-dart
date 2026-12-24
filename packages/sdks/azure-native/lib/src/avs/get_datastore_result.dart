// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_pool_volume_response.dart';
import 'elastic_san_volume_response.dart';
import 'net_app_volume_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDatastore.
class const GetDatastoreResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An iSCSI volume
  final DiskPoolVolumeResponse? diskPoolVolume,

  /// An Elastic SAN volume
  final ElasticSanVolumeResponse? elasticSanVolume,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// An Azure NetApp Files volume
  final NetAppVolumeResponse? netAppVolume,

  /// The state of the datastore provisioning
  final String? provisioningState,

  /// The operational status of the datastore
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'diskPoolVolume': ?diskPoolVolume?.toMap(),
      'elasticSanVolume': ?elasticSanVolume?.toMap(),
      'id': ?id,
      'name': ?name,
      'netAppVolume': ?netAppVolume?.toMap(),
      'provisioningState': ?provisioningState,
      'status': ?status,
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
      diskPoolVolume: pulumi.decodeNullableObject(
        map['diskPoolVolume'],
        DiskPoolVolumeResponse.fromMap,
      ),
      elasticSanVolume: pulumi.decodeNullableObject(
        map['elasticSanVolume'],
        ElasticSanVolumeResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      netAppVolume: pulumi.decodeNullableObject(
        map['netAppVolume'],
        NetAppVolumeResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
