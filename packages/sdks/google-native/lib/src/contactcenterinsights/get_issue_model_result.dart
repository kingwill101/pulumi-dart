// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_issue_model_input_data_config_response.dart';
import 'google_cloud_contactcenterinsights_v1_issue_model_label_stats_response.dart';

/// Result data returned by getIssueModel.
class const GetIssueModelResult({
  /// The time at which this issue model was created.
  final String? createTime,

  /// The representative name for the issue model.
  final String? displayName,

  /// Configs for the input data that used to create the issue model.
  final GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigResponse?
  inputDataConfig,

  /// Number of issues in this issue model.
  final String? issueCount,

  /// Language of the model.
  final String? languageCode,

  /// Type of the model.
  final String? modelType,

  /// Immutable. The resource name of the issue model. Format: projects/{project}/locations/{location}/issueModels/{issue_model}
  final String? name,

  /// State of the model.
  final String? state,

  /// Immutable. The issue model's label statistics on its training data.
  final GoogleCloudContactcenterinsightsV1IssueModelLabelStatsResponse?
  trainingStats,

  /// The most recent time at which the issue model was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'inputDataConfig': ?inputDataConfig?.toMap(),
      'issueCount': ?issueCount,
      'languageCode': ?languageCode,
      'modelType': ?modelType,
      'name': ?name,
      'state': ?state,
      'trainingStats': ?trainingStats?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputDataConfig: pulumi.decodeNullableObject(
        map['inputDataConfig'],
        GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigResponse
            .fromMap,
      ),
      issueCount: pulumi.decodeOptional(map['issueCount'], pulumi.decodeString),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      modelType: pulumi.decodeOptional(map['modelType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      trainingStats: pulumi.decodeNullableObject(
        map['trainingStats'],
        GoogleCloudContactcenterinsightsV1IssueModelLabelStatsResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
