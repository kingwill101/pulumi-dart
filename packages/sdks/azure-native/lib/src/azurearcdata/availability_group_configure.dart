// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'primary_allow_connections.dart';
import 'secondary_allow_connections.dart';
import 'seeding_mode.dart';

/// The specifications of the availability group replica configuration
class const AvailabilityGroupConfigure({
  /// Property that determines whether a given availability replica can run in synchronous-commit mode
  final pulumi.Input<dynamic>? availabilityMode,

  /// Represents the user-specified priority for performing backups on this replica relative to the other replicas in the same availability group.
  final pulumi.Input<int?>? backupPriority,

  /// Name of certificate to use for authentication. Required if any CERTIFICATE authentication modes are specified.
  final pulumi.Input<String?>? certificateName,

  /// Permitted authentication modes for the mirroring endpoint.
  final pulumi.Input<dynamic>? endpointAuthenticationMode,

  /// The login which will connect to the mirroring endpoint.
  final pulumi.Input<String?>? endpointConnectLogin,

  /// Name of the mirroring endpoint URL
  final pulumi.Input<String?>? endpointName,

  /// Mirroring endpoint URL of availability group replica
  final pulumi.Input<String?>? endpointUrl,

  /// Property to set the failover mode of the availability group replica
  final pulumi.Input<dynamic>? failoverMode,

  /// Whether the primary replica should allow all connections or only READ_WRITE connections (disallowing ReadOnly connections)
  final pulumi.Input<PrimaryAllowConnections?>? primaryAllowConnections,

  /// Connectivity endpoint (URL) of the read only availability replica.
  final pulumi.Input<String?>? readOnlyRoutingUrl,

  /// Connectivity endpoint (URL) of the read write availability replica.
  final pulumi.Input<String?>? readWriteRoutingUrl,

  /// Whether the secondary replica should allow all connections, no connections, or only ReadOnly connections.
  final pulumi.Input<SecondaryAllowConnections?>? secondaryAllowConnections,

  /// Specifies how the secondary replica will be initially seeded. AUTOMATIC enables direct seeding. This method will seed the secondary replica over the network. This method does not require you to backup and restore a copy of the primary database on the replica. MANUAL specifies manual seeding (default). This method requires you to create a backup of the database on the primary replica and manually restore that backup on the secondary replica.
  final pulumi.Input<SeedingMode?>? seedingMode,

  /// The time-out period of availability group session replica, in seconds.
  final pulumi.Input<int?>? sessionTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityMode': ?availabilityMode,
      'backupPriority': ?backupPriority,
      'certificateName': ?certificateName,
      'endpointAuthenticationMode': ?endpointAuthenticationMode,
      'endpointConnectLogin': ?endpointConnectLogin,
      'endpointName': ?endpointName,
      'endpointUrl': ?endpointUrl,
      'failoverMode': ?failoverMode,
      'primaryAllowConnections':
          ?pulumi.Input.mapOptionalInputValue<PrimaryAllowConnections, String>(
            primaryAllowConnections,
            (value) => value.wireValue,
          ),
      'readOnlyRoutingUrl': ?readOnlyRoutingUrl,
      'readWriteRoutingUrl': ?readWriteRoutingUrl,
      'secondaryAllowConnections':
          ?pulumi.Input.mapOptionalInputValue<
            SecondaryAllowConnections,
            String
          >(secondaryAllowConnections, (value) => value.wireValue),
      'seedingMode': ?pulumi.Input.mapOptionalInputValue<SeedingMode, String>(
        seedingMode,
        (value) => value.wireValue,
      ),
      'sessionTimeout': ?sessionTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityMode: pulumi.decodeOptionalInput(
        map['availabilityMode'],
        (value) => value,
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
        (value) => value,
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
        (value) => value,
      ),
      primaryAllowConnections: pulumi.decodeEnumOptionalInput(
        map['primaryAllowConnections'],
        PrimaryAllowConnections.fromValue,
      ),
      readOnlyRoutingUrl: pulumi.decodeOptionalInput(
        map['readOnlyRoutingUrl'],
        pulumi.decodeString,
      ),
      readWriteRoutingUrl: pulumi.decodeOptionalInput(
        map['readWriteRoutingUrl'],
        pulumi.decodeString,
      ),
      secondaryAllowConnections: pulumi.decodeEnumOptionalInput(
        map['secondaryAllowConnections'],
        SecondaryAllowConnections.fromValue,
      ),
      seedingMode: pulumi.decodeEnumOptionalInput(
        map['seedingMode'],
        SeedingMode.fromValue,
      ),
      sessionTimeout: pulumi.decodeOptionalInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
    );
  }
}
