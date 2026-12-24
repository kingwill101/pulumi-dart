// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_avs_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_avs_cluster_args_doc}
class const ClusterArgs({
  /// Name of the cluster
  final pulumi.Input<String?>? clusterName,

  /// The cluster size
  final pulumi.Input<int?>? clusterSize,

  /// The hosts
  final pulumi.Input<List<String>?>? hosts,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU (Stock Keeping Unit) assigned to this resource.
  required final pulumi.Input<Sku> sku,

  /// Name of the vsan datastore associated with the cluster
  final pulumi.Input<String?>? vsanDatastoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'clusterSize': ?clusterSize,
      'hosts': ?hosts,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'vsanDatastoreName': ?vsanDatastoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterSize: pulumi.decodeOptionalInput(
        map['clusterSize'],
        pulumi.decodeInt,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      vsanDatastoreName: pulumi.decodeOptionalInput(
        map['vsanDatastoreName'],
        pulumi.decodeString,
      ),
    );
  }
}
