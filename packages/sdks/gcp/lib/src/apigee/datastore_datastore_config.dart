// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatastoreDatastoreConfig({
  /// The name of the Cloud Storage bucket. Required for `gcs` target type.
  final pulumi.Input<String?>? bucketName,

  /// The name of the BigQuery dataset. Required for `bigquery` target type.
  final pulumi.Input<String?>? datasetName,

  /// The path within the Cloud Storage bucket. Used for `gcs` target type.
  final pulumi.Input<String?>? path,

  /// The GCP project ID that the datastore target resides in.
  required final pulumi.Input<String> projectId,

  /// The prefix for BigQuery table names. Used for `bigquery` target type.
  final pulumi.Input<String?>? tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'datasetName': ?datasetName,
      'path': ?path,
      'projectId': projectId,
      'tablePrefix': ?tablePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      datasetName: pulumi.decodeOptionalInput(
        map['datasetName'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      tablePrefix: pulumi.decodeOptionalInput(
        map['tablePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
