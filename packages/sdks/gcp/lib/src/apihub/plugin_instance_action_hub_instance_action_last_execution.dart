// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginInstanceActionHubInstanceActionLastExecution({
  /// The last execution end time of the plugin instance.
  final pulumi.Input<String?>? endTime,

  /// Error message describing the failure, if any, during Create, Delete or
  /// ApplyConfig operation corresponding to the plugin instance.This field will
  /// only be populated if the plugin instance is in the ERROR or FAILED state.
  final pulumi.Input<String?>? errorMessage,

  /// The result of the last execution of the plugin instance.
  /// Possible values:
  /// RESULT_UNSPECIFIED
  /// SUCCEEDED
  /// FAILED
  final pulumi.Input<String?>? result,

  /// The last execution start time of the plugin instance.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'errorMessage': ?errorMessage,
      'result': ?result,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
