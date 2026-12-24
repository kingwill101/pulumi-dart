// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_identity.dart';

/// {@template pulumi_arckubernetes_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_arckubernetes_cluster_cluster_args_doc}
class const ClusterArgs({
  /// Specifies the base64-encoded public certificate used by the agent to do the initial handshake to the backend services in Azure. Changing this forces a new Arc Kubernetes Cluster to be created.
  required final pulumi.Input<String> agentPublicKeyCertificate,

  /// An `identity` block as defined below. Changing this forces a new Arc Kubernetes Cluster to be created.
  required final pulumi.Input<ClusterIdentity> identity,

  /// Specifies the Azure Region where the Arc Kubernetes Cluster should exist. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Arc Kubernetes Cluster. Changing this forces a new Arc Kubernetes Cluster to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Arc Kubernetes Cluster should exist. Changing this forces a new Arc Kubernetes Cluster to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Arc Kubernetes Cluster.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPublicKeyCertificate': agentPublicKeyCertificate,
      'identity':
          pulumi.Input.mapInputValue<ClusterIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPublicKeyCertificate: pulumi.decodeInput(
        map['agentPublicKeyCertificate'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
