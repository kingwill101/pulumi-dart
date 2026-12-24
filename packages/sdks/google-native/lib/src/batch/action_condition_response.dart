// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Conditions for actions to deal with task failures.
class const ActionConditionResponse({
  /// Exit codes of a task execution. If there are more than 1 exit codes, when task executes with any of the exit code in the list, the condition is met and the action will be executed.
  required final pulumi.Input<List<int>> exitCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exitCodes': exitCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exitCodes: pulumi.decodeInput(
        map['exitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
