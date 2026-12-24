// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_create_properties.dart';
import 'cluster_identity.dart';

/// {@template pulumi_hdinsight_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_cluster_args_doc}
class const ClusterArgs({
  /// The name of the cluster.
  final pulumi.Input<String?>? clusterName,

  /// The identity of the cluster, if configured.
  final pulumi.Input<ClusterIdentity?>? identity,

  /// The location of the cluster.
  final pulumi.Input<String?>? location,

  /// The cluster create parameters.
  final pulumi.Input<ClusterCreateProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCreateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ClusterCreateProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
