// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single target dataset to which all data will be streamed.
class const SingleTargetDataset({
  /// The dataset ID of the target dataset. DatasetIds allowed characters: https://cloud.google.com/bigquery/docs/reference/rest/v2/datasets#datasetreference.
  final pulumi.Input<String?>? datasetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetId': ?datasetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
    );
  }
}
