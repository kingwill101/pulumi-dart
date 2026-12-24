// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'command.dart';

/// The definition of a Test.
class const Test({
  /// The commands used in the test.
  required final pulumi.Input<List<Command>> commands,

  /// Indicates if this test is active.It doesn't schedule test for not active Test.
  final pulumi.Input<bool?>? isActive,

  /// The type of the test.
  required final pulumi.Input<dynamic> testType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands':
          pulumi.Input.mapInputValue<List<Command>, List<Map<String, dynamic>>>(
            commands,
            (value) => pulumi.Input.encodeList<Command, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'isActive': ?isActive,
      'testType': testType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeObjectList(value, Command.fromMap),
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      testType: pulumi.decodeInput(map['testType'], (value) => value),
    );
  }
}
