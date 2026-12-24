// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about the execution of the investigation
class const InvestigationExecutionResponse({
  /// The time at which the investigation execution completed (in UTC)
  final pulumi.Input<String?>? completedAt,

  /// The state of the investigation execution
  required final pulumi.Input<String> runState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'completedAt': ?completedAt, 'runState': runState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedAt: pulumi.decodeOptionalInput(
        map['completedAt'],
        pulumi.decodeString,
      ),
      runState: pulumi.decodeInput(map['runState'], pulumi.decodeString),
    );
  }
}
