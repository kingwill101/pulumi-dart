// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_tensorboard_time_series_metadata_response.dart';

/// Result data returned by getTimeSeries.
class const GetTimeSeriesAiplatformV1beta1Result({
  /// Timestamp when this TensorboardTimeSeries was created.
  final String? createTime,

  /// Description of this TensorboardTimeSeries.
  final String? description,

  /// User provided name of this TensorboardTimeSeries. This value should be unique among all TensorboardTimeSeries resources belonging to the same TensorboardRun resource (parent resource).
  final String? displayName,

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// Scalar, Tensor, or Blob metadata for this TensorboardTimeSeries.
  final GoogleCloudAiplatformV1beta1TensorboardTimeSeriesMetadataResponse?
  metadata,

  /// Name of the TensorboardTimeSeries.
  final String? name,

  /// Data of the current plugin, with the size limited to 65KB.
  final String? pluginData,

  /// Immutable. Name of the plugin this time series pertain to. Such as Scalar, Tensor, Blob
  final String? pluginName,

  /// Timestamp when this TensorboardTimeSeries was last updated.
  final String? updateTime,

  /// Immutable. Type of TensorboardTimeSeries value.
  final String? valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'pluginData': ?pluginData,
      'pluginName': ?pluginName,
      'updateTime': ?updateTime,
      'valueType': ?valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        GoogleCloudAiplatformV1beta1TensorboardTimeSeriesMetadataResponse
            .fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pluginData: pulumi.decodeOptional(map['pluginData'], pulumi.decodeString),
      pluginName: pulumi.decodeOptional(map['pluginName'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      valueType: pulumi.decodeOptional(map['valueType'], pulumi.decodeString),
    );
  }
}
