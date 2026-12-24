// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arg_response.dart';

/// Migration Wave Properties class.
class const WavePropertiesResponse({
  /// Actual start date of the wave.
  required final pulumi.Input<String> actualStartDate,

  /// ARG query and other details to create workloads within a wave
  required final pulumi.Input<ArgResponse> arg,

  /// Description of the wave.
  final pulumi.Input<String?>? description,

  /// Display Name of the wave.
  required final pulumi.Input<String> displayName,

  /// Planned completion date of the wave.
  final pulumi.Input<String?>? plannedCompletionDate,

  /// Planned start date of the wave.
  required final pulumi.Input<String> plannedStartDate,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The current stage of the wave.
  required final pulumi.Input<String> stage,

  /// The status of the wave.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualStartDate': actualStartDate,
      'arg': pulumi.Input.mapInputValue<ArgResponse, Map<String, dynamic>>(
        arg,
        (value) => value.toMap(),
      ),
      'description': ?description,
      'displayName': displayName,
      'plannedCompletionDate': ?plannedCompletionDate,
      'plannedStartDate': plannedStartDate,
      'provisioningState': provisioningState,
      'stage': stage,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualStartDate: pulumi.decodeInput(
        map['actualStartDate'],
        pulumi.decodeString,
      ),
      arg: pulumi.decodeObjectInput(map['arg'], ArgResponse.fromMap),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      plannedCompletionDate: pulumi.decodeOptionalInput(
        map['plannedCompletionDate'],
        pulumi.decodeString,
      ),
      plannedStartDate: pulumi.decodeInput(
        map['plannedStartDate'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
