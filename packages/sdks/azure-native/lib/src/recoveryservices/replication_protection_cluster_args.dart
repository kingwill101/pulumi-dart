// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_protection_cluster_properties.dart';

/// {@template pulumi_recoveryservices_replication_protection_cluster_args_doc}
/// The set of arguments for ReplicationProtectionCluster.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_protection_cluster_args_doc}
class const ReplicationProtectionClusterArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// The custom data.
  final pulumi.Input<ReplicationProtectionClusterProperties?>? properties,

  /// Protection container name.
  required final pulumi.Input<String> protectionContainerName,

  /// Replication protection cluster name.
  final pulumi.Input<String?>? replicationProtectionClusterName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationProtectionClusterProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectionContainerName': protectionContainerName,
      'replicationProtectionClusterName': ?replicationProtectionClusterName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ReplicationProtectionClusterProperties.fromMap,
      ),
      protectionContainerName: pulumi.decodeInput(
        map['protectionContainerName'],
        pulumi.decodeString,
      ),
      replicationProtectionClusterName: pulumi.decodeOptionalInput(
        map['replicationProtectionClusterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
