// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'argument_response.dart';
import 'set_value_response.dart';

class const OverrideTaskStepPropertiesResponse({
  /// Gets or sets the collection of override arguments to be used when
  /// executing a build step.
  final pulumi.Input<List<ArgumentResponse>?>? arguments,

  /// The source context against which run has to be queued.
  final pulumi.Input<String?>? contextPath,

  /// The file against which run has to be queued.
  final pulumi.Input<String?>? file,

  /// The name of the target build stage for the docker build.
  final pulumi.Input<String?>? target,

  /// Base64 encoded update trigger token that will be attached with the base image trigger webhook.
  final pulumi.Input<String?>? updateTriggerToken,

  /// The collection of overridable values that can be passed when running a Task.
  final pulumi.Input<List<SetValueResponse>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArgumentResponse>,
            List<Map<String, dynamic>>
          >(
            arguments,
            (value) =>
                pulumi.Input.encodeList<ArgumentResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'contextPath': ?contextPath,
      'file': ?file,
      'target': ?target,
      'updateTriggerToken': ?updateTriggerToken,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeObjectList(value, ArgumentResponse.fromMap),
      ),
      contextPath: pulumi.decodeOptionalInput(
        map['contextPath'],
        pulumi.decodeString,
      ),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      updateTriggerToken: pulumi.decodeOptionalInput(
        map['updateTriggerToken'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(value, SetValueResponse.fromMap),
      ),
    );
  }
}
