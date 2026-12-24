// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extensions_resource_status_response.dart';

/// The instance view of a machine run command.
class const MachineRunCommandInstanceViewResponse({
  /// Script end time.
  final pulumi.Input<String?>? endTime,

  /// Script error stream.
  final pulumi.Input<String?>? error,

  /// Communicate script configuration errors or execution messages.
  final pulumi.Input<String?>? executionMessage,

  /// Script execution status.
  final pulumi.Input<String?>? executionState,

  /// Exit code returned from script execution.
  final pulumi.Input<int?>? exitCode,

  /// Script output stream.
  final pulumi.Input<String?>? output,

  /// Script start time.
  final pulumi.Input<String?>? startTime,

  /// The  status information.
  final pulumi.Input<List<ExtensionsResourceStatusResponse>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'error': ?error,
      'executionMessage': ?executionMessage,
      'executionState': ?executionState,
      'exitCode': ?exitCode,
      'output': ?output,
      'startTime': ?startTime,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionsResourceStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionsResourceStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      executionMessage: pulumi.decodeOptionalInput(
        map['executionMessage'],
        pulumi.decodeString,
      ),
      executionState: pulumi.decodeOptionalInput(
        map['executionState'],
        pulumi.decodeString,
      ),
      exitCode: pulumi.decodeOptionalInput(map['exitCode'], pulumi.decodeInt),
      output: pulumi.decodeOptionalInput(map['output'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ExtensionsResourceStatusResponse.fromMap,
        ),
      ),
    );
  }
}
