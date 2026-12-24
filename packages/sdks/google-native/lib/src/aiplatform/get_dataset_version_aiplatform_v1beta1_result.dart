// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatasetVersion.
class const GetDatasetVersionAiplatformV1beta1Result({
  /// Name of the associated BigQuery dataset.
  final String? bigQueryDatasetName,

  /// Timestamp when this DatasetVersion was created.
  final String? createTime,

  /// Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// The resource name of the DatasetVersion.
  final String? name,

  /// Timestamp when this DatasetVersion was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryDatasetName': ?bigQueryDatasetName,
      'createTime': ?createTime,
      'etag': ?etag,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryDatasetName: pulumi.decodeOptional(
        map['bigQueryDatasetName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
