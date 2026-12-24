// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_ashared_disk_replication_details.dart';
import 'current_scenario_details.dart';
import 'health_error.dart';

/// Shared Disk Replication item custom data details.
class const SharedDiskReplicationItemProperties({
  /// The Current active location of the PE.
  final pulumi.Input<String?>? activeLocation,

  /// The allowed operations on the Replication protected item.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// The current scenario.
  final pulumi.Input<CurrentScenarioDetails?>? currentScenario,

  /// List of health errors.
  final pulumi.Input<List<HealthError>?>? healthErrors,

  /// The protection state of shared disk.
  final pulumi.Input<String?>? protectionState,

  /// The consolidated protection health for the VM taking any issues with SRS as well as all the replication units associated with the VM's replication group into account. This is a string representation of the ProtectionHealth enumeration.
  final pulumi.Input<String?>? replicationHealth,

  /// The Replication provider custom settings.
  final pulumi.Input<A2ASharedDiskReplicationDetails?>?
  sharedDiskProviderSpecificDetails,

  /// The tfo state of shared disk.
  final pulumi.Input<String?>? testFailoverState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocation': ?activeLocation,
      'allowedOperations': ?allowedOperations,
      'currentScenario':
          ?pulumi.Input.mapOptionalInputValue<
            CurrentScenarioDetails,
            Map<String, dynamic>
          >(currentScenario, (value) => value.toMap()),
      'healthErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthError>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<HealthError, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'protectionState': ?protectionState,
      'replicationHealth': ?replicationHealth,
      'sharedDiskProviderSpecificDetails':
          ?pulumi.Input.mapOptionalInputValue<
            A2ASharedDiskReplicationDetails,
            Map<String, dynamic>
          >(sharedDiskProviderSpecificDetails, (value) => value.toMap()),
      'testFailoverState': ?testFailoverState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeLocation: pulumi.decodeOptionalInput(
        map['activeLocation'],
        pulumi.decodeString,
      ),
      allowedOperations: pulumi.decodeOptionalInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      currentScenario: pulumi.decodeOptionalObjectInput(
        map['currentScenario'],
        CurrentScenarioDetails.fromMap,
      ),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthError.fromMap),
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      replicationHealth: pulumi.decodeOptionalInput(
        map['replicationHealth'],
        pulumi.decodeString,
      ),
      sharedDiskProviderSpecificDetails: pulumi.decodeOptionalObjectInput(
        map['sharedDiskProviderSpecificDetails'],
        A2ASharedDiskReplicationDetails.fromMap,
      ),
      testFailoverState: pulumi.decodeOptionalInput(
        map['testFailoverState'],
        pulumi.decodeString,
      ),
    );
  }
}
