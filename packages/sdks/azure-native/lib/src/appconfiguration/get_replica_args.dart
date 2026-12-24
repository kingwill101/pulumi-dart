// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_replica_args_doc}
/// Arguments for getReplica.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_replica_args_doc}
class const GetReplicaArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// The name of the replica.
  required final pulumi.Input<String> replicaName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'replicaName': replicaName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
        pulumi.decodeString,
      ),
      replicaName: pulumi.decodeInput(map['replicaName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
