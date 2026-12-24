// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_preferences_response.dart';
import 'encryption_configuration_response.dart';
import 'schedule_options_response.dart';
import 'user_info_response.dart';

/// Result data returned by getTransferConfig.
class const GetTransferConfigResult({
  /// The number of days to look back to automatically refresh the data. For example, if `data_refresh_window_days = 10`, then every day BigQuery reingests data for [today-10, today-1], rather than ingesting data for just [today-1]. Only valid if the data source supports the feature. Set the value to 0 to use the default value.
  final int? dataRefreshWindowDays,

  /// Data source ID. This cannot be changed once data transfer is created. The full list of available data source IDs can be returned through an API call: https://cloud.google.com/bigquery-transfer/docs/reference/datatransfer/rest/v1/projects.locations.dataSources/list
  final String? dataSourceId,

  /// Region in which BigQuery dataset is located.
  final String? datasetRegion,

  /// The BigQuery target dataset id.
  final String? destinationDatasetId,

  /// Is this config disabled. When set to true, no runs are scheduled for a given transfer.
  final bool? disabled,

  /// User specified display name for the data transfer.
  final String? displayName,

  /// Email notifications will be sent according to these preferences to the email address of the user who owns this transfer config.
  final EmailPreferencesResponse? emailPreferences,

  /// The encryption configuration part. Currently, it is only used for the optional KMS key name. The BigQuery service account of your project must be granted permissions to use the key. Read methods will return the key name applied in effect. Write methods will apply the key if it is present, or otherwise try to apply project default keys if it is absent.
  final EncryptionConfigurationResponse? encryptionConfiguration,

  /// The resource name of the transfer config. Transfer config names have the form either `projects/{project_id}/locations/{region}/transferConfigs/{config_id}` or `projects/{project_id}/transferConfigs/{config_id}`, where `config_id` is usually a UUID, even though it is not guaranteed or required. The name is ignored when creating a transfer config.
  final String? name,

  /// Next time when data transfer will run.
  final String? nextRunTime,

  /// Pub/Sub topic where notifications will be sent after transfer runs associated with this transfer config finish. The format for specifying a pubsub topic is: `projects/{project}/topics/{topic}`
  final String? notificationPubsubTopic,

  /// Information about the user whose credentials are used to transfer data. Populated only for `transferConfigs.get` requests. In case the user information is not available, this field will not be populated.
  final UserInfoResponse? ownerInfo,

  /// Parameters specific to each data source. For more information see the bq tab in the 'Setting up a data transfer' section for each data source. For example the parameters for Cloud Storage transfers are listed here: https://cloud.google.com/bigquery-transfer/docs/cloud-storage-transfer#bq
  final Map<String, String>? params,

  /// Data transfer schedule. If the data source does not support a custom schedule, this should be empty. If it is empty, the default value for the data source will be used. The specified times are in UTC. Examples of valid format: `1st,3rd monday of month 15:30`, `every wed,fri of jan,jun 13:15`, and `first sunday of quarter 00:00`. See more explanation about the format here: https://cloud.google.com/appengine/docs/flexible/python/scheduling-jobs-with-cron-yaml#the_schedule_format NOTE: The minimum interval time between recurring transfers depends on the data source; refer to the documentation for your data source.
  final String? schedule,

  /// Options customizing the data transfer schedule.
  final ScheduleOptionsResponse? scheduleOptions,

  /// State of the most recently updated transfer run.
  final String? state,

  /// Data transfer modification time. Ignored by server on input.
  final String? updateTime,

  /// Deprecated. Unique ID of the user on whose behalf transfer is done.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRefreshWindowDays': ?dataRefreshWindowDays,
      'dataSourceId': ?dataSourceId,
      'datasetRegion': ?datasetRegion,
      'destinationDatasetId': ?destinationDatasetId,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'emailPreferences': ?emailPreferences?.toMap(),
      'encryptionConfiguration': ?encryptionConfiguration?.toMap(),
      'name': ?name,
      'nextRunTime': ?nextRunTime,
      'notificationPubsubTopic': ?notificationPubsubTopic,
      'ownerInfo': ?ownerInfo?.toMap(),
      'params': ?params,
      'schedule': ?schedule,
      'scheduleOptions': ?scheduleOptions?.toMap(),
      'state': ?state,
      'updateTime': ?updateTime,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRefreshWindowDays: pulumi.decodeOptional(
        map['dataRefreshWindowDays'],
        pulumi.decodeInt,
      ),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      datasetRegion: pulumi.decodeOptional(
        map['datasetRegion'],
        pulumi.decodeString,
      ),
      destinationDatasetId: pulumi.decodeOptional(
        map['destinationDatasetId'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailPreferences: pulumi.decodeNullableObject(
        map['emailPreferences'],
        EmailPreferencesResponse.fromMap,
      ),
      encryptionConfiguration: pulumi.decodeNullableObject(
        map['encryptionConfiguration'],
        EncryptionConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextRunTime: pulumi.decodeOptional(
        map['nextRunTime'],
        pulumi.decodeString,
      ),
      notificationPubsubTopic: pulumi.decodeOptional(
        map['notificationPubsubTopic'],
        pulumi.decodeString,
      ),
      ownerInfo: pulumi.decodeNullableObject(
        map['ownerInfo'],
        UserInfoResponse.fromMap,
      ),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schedule: pulumi.decodeOptional(map['schedule'], pulumi.decodeString),
      scheduleOptions: pulumi.decodeNullableObject(
        map['scheduleOptions'],
        ScheduleOptionsResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
