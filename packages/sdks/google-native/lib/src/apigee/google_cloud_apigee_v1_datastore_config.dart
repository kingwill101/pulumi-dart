// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration detail for datastore
class const GoogleCloudApigeeV1DatastoreConfig({
  /// Name of the Cloud Storage bucket. Required for `gcs` target_type.
  final pulumi.Input<String?>? bucketName,

  /// BigQuery dataset name Required for `bigquery` target_type.
  final pulumi.Input<String?>? datasetName,

  /// Path of Cloud Storage bucket Required for `gcs` target_type.
  final pulumi.Input<String?>? path,

  /// GCP project in which the datastore exists
  required final pulumi.Input<String> project,

  /// Prefix of BigQuery table Required for `bigquery` target_type.
  final pulumi.Input<String?>? tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'datasetName': ?datasetName,
      'path': ?path,
      'project': project,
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
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      tablePrefix: pulumi.decodeOptionalInput(
        map['tablePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
