// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_identity.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// Specifies the base64-encoded public certificate used by the agent to do the initial handshake to the backend services in Azure. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? agentPublicKeyCertificate,

  /// Version of the agent running on the cluster resource.
  final pulumi.Input<String?>? agentVersion,

  /// The distribution running on this Arc Kubernetes Cluster.
  final pulumi.Input<String?>? distribution,

  /// An `identity` block as defined below. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<ClusterIdentity?>? identity,

  /// The infrastructure on which the Arc Kubernetes Cluster is running on.
  final pulumi.Input<String?>? infrastructure,

  /// The Kubernetes version of the cluster resource.
  final pulumi.Input<String?>? kubernetesVersion,

  /// Specifies the Azure Region where the Arc Kubernetes Cluster should exist. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Arc Kubernetes Cluster. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The cluster offering.
  final pulumi.Input<String?>? offering,

  /// Specifies the name of the Resource Group where the Arc Kubernetes Cluster should exist. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Arc Kubernetes Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Number of CPU cores present in the cluster resource.
  final pulumi.Input<int?>? totalCoreCount,

  /// Number of nodes present in the cluster resource.
  final pulumi.Input<int?>? totalNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPublicKeyCertificate': ?agentPublicKeyCertificate,
      'agentVersion': ?agentVersion,
      'distribution': ?distribution,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'infrastructure': ?infrastructure,
      'kubernetesVersion': ?kubernetesVersion,
      'location': ?location,
      'name': ?name,
      'offering': ?offering,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'totalCoreCount': ?totalCoreCount,
      'totalNodeCount': ?totalNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPublicKeyCertificate: pulumi.decodeOptionalInput(
        map['agentPublicKeyCertificate'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ClusterIdentity.fromMap,
      ),
      infrastructure: pulumi.decodeOptionalInput(
        map['infrastructure'],
        pulumi.decodeString,
      ),
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      offering: pulumi.decodeOptionalInput(
        map['offering'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalCoreCount: pulumi.decodeOptionalInput(
        map['totalCoreCount'],
        pulumi.decodeInt,
      ),
      totalNodeCount: pulumi.decodeOptionalInput(
        map['totalNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
