// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_replica_args_doc}
/// The set of arguments for Replica.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_replica_args_doc}
class const ReplicaArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// The location of the replica.
  final pulumi.Input<String?>? location,

  /// The name of the replica.
  final pulumi.Input<String?>? replicaName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'location': ?location,
      'replicaName': ?replicaName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      replicaName: pulumi.decodeOptionalInput(
        map['replicaName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
