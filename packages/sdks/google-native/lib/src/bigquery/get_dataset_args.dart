// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquery_v2_get_dataset_args_doc}
/// Arguments for getDataset.
/// {@endtemplate}
/// {@macro pulumi_bigquery_v2_get_dataset_args_doc}
class const GetDatasetArgs({
  required final pulumi.Input<String> datasetId,
  final pulumi.Input<String?>? datasetView,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'datasetView': ?datasetView,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      datasetView: pulumi.decodeOptionalInput(
        map['datasetView'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
