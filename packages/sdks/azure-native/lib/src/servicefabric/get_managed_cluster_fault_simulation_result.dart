// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fault_simulation_details_response.dart';

/// Result data returned by getManagedClusterFaultSimulation.
class const GetManagedClusterFaultSimulationResult({
  /// Fault simulation details
  final FaultSimulationDetailsResponse? details,

  /// The end time of the fault simulation.
  final String? endTime,

  /// unique identifier for the fault simulation.
  final String? simulationId,

  /// The start time of the fault simulation.
  final String? startTime,

  /// Fault simulation status
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details?.toMap(),
      'endTime': ?endTime,
      'simulationId': ?simulationId,
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeNullableObject(
        map['details'],
        FaultSimulationDetailsResponse.fromMap,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      simulationId: pulumi.decodeOptional(
        map['simulationId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
