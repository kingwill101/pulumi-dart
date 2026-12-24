// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'base_image_dependency_response.dart';
import 'set_value_response.dart';

/// The properties of a task step.
class const FileTaskStepResponse({
  /// List of base image dependencies for a step.
  required final pulumi.Input<List<BaseImageDependencyResponse>>
  baseImageDependencies,

  /// The token (git PAT or SAS token of storage account blob) associated with the context for a step.
  final pulumi.Input<String?>? contextAccessToken,

  /// The URL(absolute or relative) of the source context for the task step.
  final pulumi.Input<String?>? contextPath,

  /// The task template/definition file path relative to the source context.
  required final pulumi.Input<String> taskFilePath,

  /// The type of the step.
  /// Expected value is 'FileTask'.
  required final pulumi.Input<String> type,

  /// The collection of overridable values that can be passed when running a task.
  final pulumi.Input<List<SetValueResponse>?>? values,

  /// The task values/parameters file path relative to the source context.
  final pulumi.Input<String?>? valuesFilePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseImageDependencies':
          pulumi.Input.mapInputValue<
            List<BaseImageDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            baseImageDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  BaseImageDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contextAccessToken': ?contextAccessToken,
      'contextPath': ?contextPath,
      'taskFilePath': taskFilePath,
      'type': type,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<SetValueResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<SetValueResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'valuesFilePath': ?valuesFilePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseImageDependencies: pulumi.decodeInput(
        map['baseImageDependencies'],
        (value) =>
            pulumi.decodeObjectList(value, BaseImageDependencyResponse.fromMap),
      ),
      contextAccessToken: pulumi.decodeOptionalInput(
        map['contextAccessToken'],
        pulumi.decodeString,
      ),
      contextPath: pulumi.decodeOptionalInput(
        map['contextPath'],
        pulumi.decodeString,
      ),
      taskFilePath: pulumi.decodeInput(
        map['taskFilePath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(value, SetValueResponse.fromMap),
      ),
      valuesFilePath: pulumi.decodeOptionalInput(
        map['valuesFilePath'],
        pulumi.decodeString,
      ),
    );
  }
}
