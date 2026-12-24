// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_replication_args_doc}
/// Arguments for getReplication.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_replication_args_doc}
class const GetReplicationArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the replication.
  required final pulumi.Input<String> replicationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'replicationName': replicationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      replicationName: pulumi.decodeInput(
        map['replicationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
