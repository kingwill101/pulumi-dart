// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionHttpRunAfter({
  /// Specifies the name of the precedent HTTP Action.
  required final pulumi.Input<String> actionName,

  /// Specifies the expected result of the precedent HTTP Action, only after which the current HTTP Action will be triggered. Possible values include `Succeeded`, `Failed`, `Skipped` and `TimedOut`.
  required final pulumi.Input<String> actionResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'actionResult': actionResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      actionResult: pulumi.decodeInput(
        map['actionResult'],
        pulumi.decodeString,
      ),
    );
  }
}
