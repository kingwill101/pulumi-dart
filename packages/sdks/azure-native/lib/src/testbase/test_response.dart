// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'command_response.dart';

/// The definition of a Test.
class const TestResponse({
  /// The commands used in the test.
  required final pulumi.Input<List<CommandResponse>> commands,

  /// Indicates if this test is active.It doesn't schedule test for not active Test.
  final pulumi.Input<bool?>? isActive,

  /// The type of the test.
  required final pulumi.Input<String> testType,

  /// Resource identifier of the validation test result.
  required final pulumi.Input<String> validationResultId,

  /// The status of the validation run of the package.
  required final pulumi.Input<String> validationRunStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands':
          pulumi.Input.mapInputValue<
            List<CommandResponse>,
            List<Map<String, dynamic>>
          >(
            commands,
            (value) =>
                pulumi.Input.encodeList<CommandResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isActive': ?isActive,
      'testType': testType,
      'validationResultId': validationResultId,
      'validationRunStatus': validationRunStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeObjectList(value, CommandResponse.fromMap),
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      testType: pulumi.decodeInput(map['testType'], pulumi.decodeString),
      validationResultId: pulumi.decodeInput(
        map['validationResultId'],
        pulumi.decodeString,
      ),
      validationRunStatus: pulumi.decodeInput(
        map['validationRunStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
