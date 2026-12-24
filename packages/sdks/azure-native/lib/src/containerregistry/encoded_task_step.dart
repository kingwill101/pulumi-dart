// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'set_value.dart';

/// The properties of a encoded task step.
class const EncodedTaskStep({
  /// The token (git PAT or SAS token of storage account blob) associated with the context for a step.
  final pulumi.Input<String?>? contextAccessToken,

  /// The URL(absolute or relative) of the source context for the task step.
  final pulumi.Input<String?>? contextPath,

  /// Base64 encoded value of the template/definition file content.
  required final pulumi.Input<String> encodedTaskContent,

  /// Base64 encoded value of the parameters/values file content.
  final pulumi.Input<String?>? encodedValuesContent,

  /// The type of the step.
  /// Expected value is 'EncodedTask'.
  required final pulumi.Input<String> type,

  /// The collection of overridable values that can be passed when running a task.
  final pulumi.Input<List<SetValue>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextAccessToken': ?contextAccessToken,
      'contextPath': ?contextPath,
      'encodedTaskContent': encodedTaskContent,
      'encodedValuesContent': ?encodedValuesContent,
      'type': type,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<SetValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) => pulumi.Input.encodeList<SetValue, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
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
      encodedTaskContent: pulumi.decodeInput(
        map['encodedTaskContent'],
        pulumi.decodeString,
      ),
      encodedValuesContent: pulumi.decodeOptionalInput(
        map['encodedValuesContent'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(value, SetValue.fromMap),
      ),
    );
  }
}
