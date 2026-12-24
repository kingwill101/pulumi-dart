// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specifications of the availability group replica configuration
class const AvailabilityGroupConfigureResponse({
  /// Property that determines whether a given availability replica can run in synchronous-commit mode
  final pulumi.Input<String?>? availabilityMode,

  /// The Availability Synchronization mode of the availability group replica.
  required final pulumi.Input<String> availabilityModeDescription,

  /// Represents the user-specified priority for performing backups on this replica relative to the other replicas in the same availability group.
  final pulumi.Input<int?>? backupPriority,

  /// Name of certificate to use for authentication. Required if any CERTIFICATE authentication modes are specified.
  final pulumi.Input<String?>? certificateName,

  /// Permitted authentication modes for the mirroring endpoint.
  final pulumi.Input<String?>? endpointAuthenticationMode,

  /// The login which will connect to the mirroring endpoint.
  final pulumi.Input<String?>? endpointConnectLogin,

  /// Name of the mirroring endpoint URL
  final pulumi.Input<String?>? endpointName,

  /// Mirroring endpoint URL of availability group replica
  final pulumi.Input<String?>? endpointUrl,

  /// Property to set the failover mode of the availability group replica
  final pulumi.Input<String?>? failoverMode,

  /// The failover mode of the availability group replica.
  required final pulumi.Input<String> failoverModeDescription,

  /// Whether the primary replica should allow all connections or only READ_WRITE connections (disallowing ReadOnly connections)
  final pulumi.Input<String?>? primaryAllowConnections,

  /// Whether the availability allows all connections or only read-write connections.
  required final pulumi.Input<String> primaryRoleAllowConnectionsDescription,

  /// Connectivity endpoint (URL) of the read only availability replica.
  final pulumi.Input<String?>? readOnlyRoutingUrl,

  /// Connectivity endpoint (URL) of the read write availability replica.
  final pulumi.Input<String?>? readWriteRoutingUrl,

  /// Date that the replica was created.
  required final pulumi.Input<String> replicaCreateDate,

  /// Date that the replica was modified.
  required final pulumi.Input<String> replicaModifyDate,

  /// Whether the secondary replica should allow all connections, no connections, or only ReadOnly connections.
  final pulumi.Input<String?>? secondaryAllowConnections,

  /// Whether an availability replica that is performing the secondary role (that is, a secondary replica) can accept connections from clients.
  required final pulumi.Input<String> secondaryRoleAllowConnectionsDescription,

  /// Specifies how the secondary replica will be initially seeded. AUTOMATIC enables direct seeding. This method will seed the secondary replica over the network. This method does not require you to backup and restore a copy of the primary database on the replica. MANUAL specifies manual seeding (default). This method requires you to create a backup of the database on the primary replica and manually restore that backup on the secondary replica.
  final pulumi.Input<String?>? seedingMode,

  /// Describes seeding mode.
  required final pulumi.Input<String> seedingModeDescription,

  /// The time-out period of availability group session replica, in seconds.
  final pulumi.Input<int?>? sessionTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityMode': ?availabilityMode,
      'availabilityModeDescription': availabilityModeDescription,
      'backupPriority': ?backupPriority,
      'certificateName': ?certificateName,
      'endpointAuthenticationMode': ?endpointAuthenticationMode,
      'endpointConnectLogin': ?endpointConnectLogin,
      'endpointName': ?endpointName,
      'endpointUrl': ?endpointUrl,
      'failoverMode': ?failoverMode,
      'failoverModeDescription': failoverModeDescription,
      'primaryAllowConnections': ?primaryAllowConnections,
      'primaryRoleAllowConnectionsDescription':
          primaryRoleAllowConnectionsDescription,
      'readOnlyRoutingUrl': ?readOnlyRoutingUrl,
      'readWriteRoutingUrl': ?readWriteRoutingUrl,
      'replicaCreateDate': replicaCreateDate,
      'replicaModifyDate': replicaModifyDate,
      'secondaryAllowConnections': ?secondaryAllowConnections,
      'secondaryRoleAllowConnectionsDescription':
          secondaryRoleAllowConnectionsDescription,
      'seedingMode': ?seedingMode,
      'seedingModeDescription': seedingModeDescription,
      'sessionTimeout': ?sessionTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityMode: pulumi.decodeOptionalInput(
        map['availabilityMode'],
        pulumi.decodeString,
      ),
      availabilityModeDescription: pulumi.decodeInput(
        map['availabilityModeDescription'],
        pulumi.decodeString,
      ),
      backupPriority: pulumi.decodeOptionalInput(
        map['backupPriority'],
        pulumi.decodeInt,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      endpointAuthenticationMode: pulumi.decodeOptionalInput(
        map['endpointAuthenticationMode'],
        pulumi.decodeString,
      ),
      endpointConnectLogin: pulumi.decodeOptionalInput(
        map['endpointConnectLogin'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      endpointUrl: pulumi.decodeOptionalInput(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
      failoverMode: pulumi.decodeOptionalInput(
        map['failoverMode'],
        pulumi.decodeString,
      ),
      failoverModeDescription: pulumi.decodeInput(
        map['failoverModeDescription'],
        pulumi.decodeString,
      ),
      primaryAllowConnections: pulumi.decodeOptionalInput(
        map['primaryAllowConnections'],
        pulumi.decodeString,
      ),
      primaryRoleAllowConnectionsDescription: pulumi.decodeInput(
        map['primaryRoleAllowConnectionsDescription'],
        pulumi.decodeString,
      ),
      readOnlyRoutingUrl: pulumi.decodeOptionalInput(
        map['readOnlyRoutingUrl'],
        pulumi.decodeString,
      ),
      readWriteRoutingUrl: pulumi.decodeOptionalInput(
        map['readWriteRoutingUrl'],
        pulumi.decodeString,
      ),
      replicaCreateDate: pulumi.decodeInput(
        map['replicaCreateDate'],
        pulumi.decodeString,
      ),
      replicaModifyDate: pulumi.decodeInput(
        map['replicaModifyDate'],
        pulumi.decodeString,
      ),
      secondaryAllowConnections: pulumi.decodeOptionalInput(
        map['secondaryAllowConnections'],
        pulumi.decodeString,
      ),
      secondaryRoleAllowConnectionsDescription: pulumi.decodeInput(
        map['secondaryRoleAllowConnectionsDescription'],
        pulumi.decodeString,
      ),
      seedingMode: pulumi.decodeOptionalInput(
        map['seedingMode'],
        pulumi.decodeString,
      ),
      seedingModeDescription: pulumi.decodeInput(
        map['seedingModeDescription'],
        pulumi.decodeString,
      ),
      sessionTimeout: pulumi.decodeOptionalInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
    );
  }
}
