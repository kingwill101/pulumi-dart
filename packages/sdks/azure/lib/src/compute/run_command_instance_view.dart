// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RunCommandInstanceView({
  final pulumi.Input<String?>? endTime,
  final pulumi.Input<String?>? errorMessage,
  final pulumi.Input<String?>? executionMessage,
  final pulumi.Input<String?>? executionState,
  final pulumi.Input<int?>? exitCode,
  final pulumi.Input<String?>? output,
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'errorMessage': ?errorMessage,
      'executionMessage': ?executionMessage,
      'executionState': ?executionState,
      'exitCode': ?exitCode,
      'output': ?output,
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
    );
  }
}
