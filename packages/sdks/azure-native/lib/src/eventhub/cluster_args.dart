// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_sku.dart';

/// {@template pulumi_eventhub_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_eventhub_cluster_args_doc}
class const ClusterArgs({
  /// The name of the Event Hubs Cluster.
  final pulumi.Input<String?>? clusterName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Properties of the cluster SKU.
  final pulumi.Input<ClusterSku?>? sku,

  /// A value that indicates whether Scaling is Supported.
  final pulumi.Input<bool?>? supportsScaling,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<ClusterSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'supportsScaling': ?supportsScaling,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ClusterSku.fromMap),
      supportsScaling: pulumi.decodeOptionalInput(
        map['supportsScaling'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
