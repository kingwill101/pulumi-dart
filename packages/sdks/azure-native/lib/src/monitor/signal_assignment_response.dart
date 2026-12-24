// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Group of signal definition assignments
class const SignalAssignmentResponse({
  /// Signal definitions referenced by their names. All definitions are combined with an AND operator.
  required final pulumi.Input<List<String>> signalDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'signalDefinitions': signalDefinitions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signalDefinitions: pulumi.decodeInput(
        map['signalDefinitions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
