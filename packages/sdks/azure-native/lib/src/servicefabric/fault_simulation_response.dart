// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fault_simulation_details_response.dart';

/// Fault simulation object with status.
class const FaultSimulationResponse({
  /// Fault simulation details
  final pulumi.Input<FaultSimulationDetailsResponse?>? details,

  /// The end time of the fault simulation.
  final pulumi.Input<String?>? endTime,

  /// unique identifier for the fault simulation.
  final pulumi.Input<String?>? simulationId,

  /// The start time of the fault simulation.
  final pulumi.Input<String?>? startTime,

  /// Fault simulation status
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            FaultSimulationDetailsResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'endTime': ?endTime,
      'simulationId': ?simulationId,
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        FaultSimulationDetailsResponse.fromMap,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      simulationId: pulumi.decodeOptionalInput(
        map['simulationId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
