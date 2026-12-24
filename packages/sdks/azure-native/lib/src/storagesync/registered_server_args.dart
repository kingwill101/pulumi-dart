// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_registered_server_args_doc}
/// The set of arguments for RegisteredServer.
/// {@endtemplate}
/// {@macro pulumi_storagesync_registered_server_args_doc}
class const RegisteredServerArgs({
  /// Registered Server Agent Version
  final pulumi.Input<String?>? agentVersion,

  /// Server ServicePrincipal Id
  final pulumi.Input<String?>? applicationId,

  /// Registered Server clusterId
  final pulumi.Input<String?>? clusterId,

  /// Registered Server clusterName
  final pulumi.Input<String?>? clusterName,

  /// Friendly Name
  final pulumi.Input<String?>? friendlyName,

  /// Apply server with newly discovered ApplicationId if available.
  final pulumi.Input<bool?>? identity,

  /// Registered Server last heart beat
  final pulumi.Input<String?>? lastHeartBeat,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Registered Server Certificate
  final pulumi.Input<String?>? serverCertificate,

  /// Registered Server serverId
  final pulumi.Input<String?>? serverId,

  /// Registered Server OS Version
  final pulumi.Input<String?>? serverOSVersion,

  /// Registered Server serverRole
  final pulumi.Input<String?>? serverRole,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'applicationId': ?applicationId,
      'clusterId': ?clusterId,
      'clusterName': ?clusterName,
      'friendlyName': ?friendlyName,
      'identity': ?identity,
      'lastHeartBeat': ?lastHeartBeat,
      'resourceGroupName': resourceGroupName,
      'serverCertificate': ?serverCertificate,
      'serverId': ?serverId,
      'serverOSVersion': ?serverOSVersion,
      'serverRole': ?serverRole,
      'storageSyncServiceName': storageSyncServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(map['identity'], pulumi.decodeBool),
      lastHeartBeat: pulumi.decodeOptionalInput(
        map['lastHeartBeat'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverCertificate: pulumi.decodeOptionalInput(
        map['serverCertificate'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      serverOSVersion: pulumi.decodeOptionalInput(
        map['serverOSVersion'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeOptionalInput(
        map['serverRole'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
