// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnforcedGuardrailConfigurationSelectiveContentGuarding({
  /// Selective guarding mode for user messages. Valid values: `SELECTIVE`, `COMPREHENSIVE`.
  final pulumi.Input<String?>? messages,

  /// Selective guarding mode for system prompts. Valid values: `SELECTIVE`, `COMPREHENSIVE`.
  final pulumi.Input<String?>? system,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messages': ?messages, 'system': ?system};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messages: pulumi.decodeOptionalInput(
        map['messages'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
    );
  }
}
