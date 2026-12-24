// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquery_get_dataset_get_dataset_args_doc}
/// Arguments for getDataset.
/// {@endtemplate}
/// {@macro pulumi_bigquery_get_dataset_get_dataset_args_doc}
class const GetDatasetArgs({
  /// The dataset ID.
  required final pulumi.Input<String> datasetId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetId': datasetId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
