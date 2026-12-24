// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_pool_volume.dart';
import 'elastic_san_volume.dart';
import 'net_app_volume.dart';

/// {@template pulumi_avs_datastore_args_doc}
/// The set of arguments for Datastore.
/// {@endtemplate}
/// {@macro pulumi_avs_datastore_args_doc}
class const DatastoreArgs({
  /// Name of the cluster
  required final pulumi.Input<String> clusterName,

  /// Name of the datastore
  final pulumi.Input<String?>? datastoreName,

  /// An iSCSI volume
  final pulumi.Input<DiskPoolVolume?>? diskPoolVolume,

  /// An Elastic SAN volume
  final pulumi.Input<ElasticSanVolume?>? elasticSanVolume,

  /// An Azure NetApp Files volume
  final pulumi.Input<NetAppVolume?>? netAppVolume,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'datastoreName': ?datastoreName,
      'diskPoolVolume':
          ?pulumi.Input.mapOptionalInputValue<
            DiskPoolVolume,
            Map<String, dynamic>
          >(diskPoolVolume, (value) => value.toMap()),
      'elasticSanVolume':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSanVolume,
            Map<String, dynamic>
          >(elasticSanVolume, (value) => value.toMap()),
      'netAppVolume':
          ?pulumi.Input.mapOptionalInputValue<
            NetAppVolume,
            Map<String, dynamic>
          >(netAppVolume, (value) => value.toMap()),
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      datastoreName: pulumi.decodeOptionalInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      diskPoolVolume: pulumi.decodeOptionalObjectInput(
        map['diskPoolVolume'],
        DiskPoolVolume.fromMap,
      ),
      elasticSanVolume: pulumi.decodeOptionalObjectInput(
        map['elasticSanVolume'],
        ElasticSanVolume.fromMap,
      ),
      netAppVolume: pulumi.decodeOptionalObjectInput(
        map['netAppVolume'],
        NetAppVolume.fromMap,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
