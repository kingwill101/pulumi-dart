// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctionsBqRoutineRoutineReference({
  /// Optional. The dataset ID of the routine.
  final pulumi.Input<String?>? datasetId,

  /// Optional. The project ID of the routine.
  final pulumi.Input<String?>? projectId,

  /// Optional. The routine ID of the routine.
  ///
  /// &lt;a name="nestedDataAnalyticsAgentLastPublishedContext"&gt;&lt;/a&gt;The `lastPublishedContext` block contains:
  final pulumi.Input<String?>? routineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': ?datasetId,
      'projectId': ?projectId,
      'routineId': ?routineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      routineId: pulumi.decodeOptionalInput(
        map['routineId'],
        pulumi.decodeString,
      ),
    );
  }
}
