// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_ashared_disk_replication_details_response.dart';
import 'current_scenario_details_response.dart';
import 'health_error_response.dart';

/// Shared Disk Replication item custom data details.
class const SharedDiskReplicationItemPropertiesResponse({
  /// The Current active location of the PE.
  final pulumi.Input<String?>? activeLocation,

  /// The allowed operations on the Replication protected item.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// The current scenario.
  final pulumi.Input<CurrentScenarioDetailsResponse?>? currentScenario,

  /// List of health errors.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The protection state of shared disk.
  final pulumi.Input<String?>? protectionState,

  /// The consolidated protection health for the VM taking any issues with SRS as well as all the replication units associated with the VM's replication group into account. This is a string representation of the ProtectionHealth enumeration.
  final pulumi.Input<String?>? replicationHealth,

  /// The Replication provider custom settings.
  final pulumi.Input<A2ASharedDiskReplicationDetailsResponse?>?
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
            CurrentScenarioDetailsResponse,
            Map<String, dynamic>
          >(currentScenario, (value) => value.toMap()),
      'healthErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectionState': ?protectionState,
      'replicationHealth': ?replicationHealth,
      'sharedDiskProviderSpecificDetails':
          ?pulumi.Input.mapOptionalInputValue<
            A2ASharedDiskReplicationDetailsResponse,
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
        CurrentScenarioDetailsResponse.fromMap,
      ),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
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
        A2ASharedDiskReplicationDetailsResponse.fromMap,
      ),
      testFailoverState: pulumi.decodeOptionalInput(
        map['testFailoverState'],
        pulumi.decodeString,
      ),
    );
  }
}
