// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorProfileLogScrubbingRule({
  /// The variable that is scrubbed from the logs.
  required final pulumi.Input<String> matchVariable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'matchVariable': matchVariable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
    );
  }
}
