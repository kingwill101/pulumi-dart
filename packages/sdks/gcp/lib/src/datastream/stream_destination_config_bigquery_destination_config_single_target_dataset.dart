// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamDestinationConfigBigqueryDestinationConfigSingleTargetDataset({
  /// Dataset ID in the format projects/{project}/datasets/{dataset_id} or
  /// {project}:{dataset_id}
  required final pulumi.Input<String> datasetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetId': datasetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
    );
  }
}
