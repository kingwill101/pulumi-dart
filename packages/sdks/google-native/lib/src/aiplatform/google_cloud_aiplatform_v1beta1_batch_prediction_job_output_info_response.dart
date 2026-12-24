// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Further describes this job's output. Supplements output_config.
class const GoogleCloudAiplatformV1beta1BatchPredictionJobOutputInfoResponse({
  /// The path of the BigQuery dataset created, in `bq://projectId.bqDatasetId` format, into which the prediction output is written.
  required final pulumi.Input<String> bigqueryOutputDataset,

  /// The name of the BigQuery table created, in `predictions_` format, into which the prediction output is written. Can be used by UI to generate the BigQuery output path, for example.
  required final pulumi.Input<String> bigqueryOutputTable,

  /// The full path of the Cloud Storage directory created, into which the prediction output is written.
  required final pulumi.Input<String> gcsOutputDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryOutputDataset': bigqueryOutputDataset,
      'bigqueryOutputTable': bigqueryOutputTable,
      'gcsOutputDirectory': gcsOutputDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryOutputDataset: pulumi.decodeInput(
        map['bigqueryOutputDataset'],
        pulumi.decodeString,
      ),
      bigqueryOutputTable: pulumi.decodeInput(
        map['bigqueryOutputTable'],
        pulumi.decodeString,
      ),
      gcsOutputDirectory: pulumi.decodeInput(
        map['gcsOutputDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
