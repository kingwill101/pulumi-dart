// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_definition_build_task_response_parameters.dart';

/// A task executed during the image definition build.
class const ImageDefinitionBuildTaskResponse({
  /// Display name to help differentiate multiple instances of the same task.
  final pulumi.Input<String?>? displayName,

  /// End time of the task.
  required final pulumi.Input<String> endTime,

  /// ID of the task instance.
  required final pulumi.Input<String> id,

  /// The URI for retrieving logs for the task execution.
  required final pulumi.Input<String> logUri,

  /// The name of the task.
  final pulumi.Input<String?>? name,

  /// Parameters for the task.
  final pulumi.Input<List<ImageDefinitionBuildTaskResponseParameters>?>?
  parameters,

  /// Start time of the task.
  required final pulumi.Input<String> startTime,

  /// The status of the task.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'endTime': endTime,
      'id': id,
      'logUri': logUri,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageDefinitionBuildTaskResponseParameters>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ImageDefinitionBuildTaskResponseParameters,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': startTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logUri: pulumi.decodeInput(map['logUri'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageDefinitionBuildTaskResponseParameters.fromMap,
        ),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
