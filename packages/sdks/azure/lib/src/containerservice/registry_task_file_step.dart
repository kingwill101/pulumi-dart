// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskFileStep({
  /// The token (Git PAT or SAS token of storage account blob) associated with the context for this step.
  final pulumi.Input<String?>? contextAccessToken,

  /// The URL (absolute or relative) of the source context for this step.
  final pulumi.Input<String?>? contextPath,

  /// Specifies a map of secret values that can be passed when running a task.
  final pulumi.Input<Map<String, String>?>? secretValues,

  /// The task template file path relative to the source context.
  required final pulumi.Input<String> taskFilePath,

  /// The parameters file path relative to the source context.
  final pulumi.Input<String?>? valueFilePath,

  /// Specifies a map of values that can be passed when running a task.
  final pulumi.Input<Map<String, String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextAccessToken': ?contextAccessToken,
      'contextPath': ?contextPath,
      'secretValues': ?secretValues,
      'taskFilePath': taskFilePath,
      'valueFilePath': ?valueFilePath,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextAccessToken: pulumi.decodeOptionalInput(
        map['contextAccessToken'],
        pulumi.decodeString,
      ),
      contextPath: pulumi.decodeOptionalInput(
        map['contextPath'],
        pulumi.decodeString,
      ),
      secretValues: pulumi.decodeOptionalInput(
        map['secretValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskFilePath: pulumi.decodeInput(
        map['taskFilePath'],
        pulumi.decodeString,
      ),
      valueFilePath: pulumi.decodeOptionalInput(
        map['valueFilePath'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
