// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_monitoring_stats_anomaly_response.dart';
import 'google_cloud_aiplatform_v1beta1_feature_stats_anomaly_response.dart';
import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_response.dart';

/// Result data returned by getFeatureGroupFeature.
class const GetFeatureGroupFeatureAiplatformV1beta1Result({
  /// Only applicable for Vertex AI Feature Store (Legacy). Timestamp when this EntityType was created.
  final String? createTime,

  /// Description of the Feature.
  final String? description,

  /// Optional. Only applicable for Vertex AI Feature Store (Legacy). If not set, use the monitoring_config defined for the EntityType this Feature belongs to. Only Features with type (Feature.ValueType) BOOL, STRING, DOUBLE or INT64 can enable monitoring. If set to true, all types of data monitoring are disabled despite the config on EntityType.
  final bool? disableMonitoring,

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// Optional. The labels with user-defined metadata to organize your Features. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information on and examples of labels. No more than 64 user labels can be associated with one Feature (System labels are excluded)." System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  final Map<String, String>? labels,

  /// Optional. Only applicable for Vertex AI Feature Store (Legacy). Deprecated: The custom monitoring configuration for this Feature, if not set, use the monitoring_config defined for the EntityType this Feature belongs to. Only Features with type (Feature.ValueType) BOOL, STRING, DOUBLE or INT64 can enable monitoring. If this is populated with FeaturestoreMonitoringConfig.disabled = true, snapshot analysis monitoring is disabled; if FeaturestoreMonitoringConfig.monitoring_interval specified, snapshot analysis monitoring is enabled. Otherwise, snapshot analysis monitoring config is same as the EntityType's this Feature belongs to.
  final GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigResponse?
  monitoringConfig,

  /// Only applicable for Vertex AI Feature Store (Legacy). A list of historical SnapshotAnalysis stats requested by user, sorted by FeatureStatsAnomaly.start_time descending.
  final List<GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse>?
  monitoringStats,

  /// Only applicable for Vertex AI Feature Store (Legacy). The list of historical stats and anomalies with specified objectives.
  final List<GoogleCloudAiplatformV1beta1FeatureMonitoringStatsAnomalyResponse>?
  monitoringStatsAnomalies,

  /// Immutable. Name of the Feature. Format: `projects/{project}/locations/{location}/featurestores/{featurestore}/entityTypes/{entity_type}/features/{feature}` `projects/{project}/locations/{location}/featureGroups/{feature_group}/features/{feature}` The last part feature is assigned by the client. The feature can be up to 64 characters long and can consist only of ASCII Latin letters A-Z and a-z, underscore(_), and ASCII digits 0-9 starting with a letter. The value will be unique given an entity type.
  final String? name,

  /// Only applicable for Vertex AI Feature Store (Legacy). Timestamp when this EntityType was most recently updated.
  final String? updateTime,

  /// Immutable. Only applicable for Vertex AI Feature Store (Legacy). Type of Feature value.
  final String? valueType,

  /// Only applicable for Vertex AI Feature Store. The name of the BigQuery Table/View columnn hosting data for this version. If no value is provided, will use feature_id.
  final String? versionColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'disableMonitoring': ?disableMonitoring,
      'etag': ?etag,
      'labels': ?labels,
      'monitoringConfig': ?monitoringConfig?.toMap(),
      'monitoringStats': ?switch (monitoringStats) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitoringStatsAnomalies': ?switch (monitoringStatsAnomalies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1FeatureMonitoringStatsAnomalyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'updateTime': ?updateTime,
      'valueType': ?valueType,
      'versionColumnName': ?versionColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableMonitoring: pulumi.decodeOptional(
        map['disableMonitoring'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      monitoringConfig: pulumi.decodeNullableObject(
        map['monitoringConfig'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigResponse
            .fromMap,
      ),
      monitoringStats: pulumi.decodeOptional(
        map['monitoringStats'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse.fromMap,
        ),
      ),
      monitoringStatsAnomalies: pulumi.decodeOptional(
        map['monitoringStatsAnomalies'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1FeatureMonitoringStatsAnomalyResponse
              .fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      valueType: pulumi.decodeOptional(map['valueType'], pulumi.decodeString),
      versionColumnName: pulumi.decodeOptional(
        map['versionColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
