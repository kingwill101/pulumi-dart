// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for using BigQuery as the destination of resource usage export.
class const BigQueryDestinationContainerV1beta1({
  /// The ID of a BigQuery Dataset.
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
