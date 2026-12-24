// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueryDefaultDataset({
  /// The dataset. Can be specified `{{dataset_id}}` if `projectId` is also set,
  /// or of the form `projects/{{project}}/datasets/{{dataset_id}}` if not.
  required final pulumi.Input<String> datasetId,

  /// The ID of the project containing this table.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetId': datasetId, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
