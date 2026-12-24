// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Current scenario details of the protected entity.
class const CurrentScenarioDetailsResponse({
  /// ARM Id of the job being executed.
  final pulumi.Input<String?>? jobId,

  /// Scenario name.
  final pulumi.Input<String?>? scenarioName,

  /// Start time of the workflow.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': ?jobId,
      'scenarioName': ?scenarioName,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      scenarioName: pulumi.decodeOptionalInput(
        map['scenarioName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
