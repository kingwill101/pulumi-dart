// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutineReferenceResponse({
  /// The ID of the dataset containing this routine.
  required final pulumi.Input<String> datasetId,

  /// The ID of the project containing this routine.
  required final pulumi.Input<String> project,

  /// The ID of the routine. The ID must contain only letters (a-z, A-Z), numbers (0-9), or underscores (_). The maximum length is 256 characters.
  required final pulumi.Input<String> routineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'project': project,
      'routineId': routineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      routineId: pulumi.decodeInput(map['routineId'], pulumi.decodeString),
    );
  }
}
