// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskEncodedStep({
  /// The token (Git PAT or SAS token of storage account blob) associated with the context for this step.
  final pulumi.Input<String?>? contextAccessToken,

  /// The URL (absolute or relative) of the source context for this step.
  final pulumi.Input<String?>? contextPath,

  /// Specifies a map of secret values that can be passed when running a task.
  final pulumi.Input<Map<String, String>?>? secretValues,

  /// The (optionally base64 encoded) content of the build template.
  required final pulumi.Input<String> taskContent,

  /// The (optionally base64 encoded) content of the build parameters.
  final pulumi.Input<String?>? valueContent,

  /// Specifies a map of values that can be passed when running a task.
  final pulumi.Input<Map<String, String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextAccessToken': ?contextAccessToken,
      'contextPath': ?contextPath,
      'secretValues': ?secretValues,
      'taskContent': taskContent,
      'valueContent': ?valueContent,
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
      taskContent: pulumi.decodeInput(map['taskContent'], pulumi.decodeString),
      valueContent: pulumi.decodeOptionalInput(
        map['valueContent'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
