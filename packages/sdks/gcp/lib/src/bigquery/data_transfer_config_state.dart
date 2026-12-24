// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_transfer_config_email_preferences.dart';
import 'data_transfer_config_encryption_configuration.dart';
import 'data_transfer_config_schedule_options.dart';
import 'data_transfer_config_schedule_options_v2.dart';
import 'data_transfer_config_sensitive_params.dart';

/// Input properties used for looking up and filtering DataTransferConfig resources.
class const DataTransferConfigState({
  /// The number of days to look back to automatically refresh the data.
  /// For example, if dataRefreshWindowDays = 10, then every day BigQuery
  /// reingests data for [today-10, today-1], rather than ingesting data for
  /// just [today-1]. Only valid if the data source supports the feature.
  /// Set the value to 0 to use the default value.
  final pulumi.Input<int?>? dataRefreshWindowDays,

  /// The data source id. Cannot be changed once the transfer config is created.
  final pulumi.Input<String?>? dataSourceId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The BigQuery target dataset id.
  final pulumi.Input<String?>? destinationDatasetId,

  /// When set to true, no runs are scheduled for a given transfer.
  final pulumi.Input<bool?>? disabled,

  /// The user specified display name for the transfer config.
  final pulumi.Input<String?>? displayName,

  /// Email notifications will be sent according to these preferences to the
  /// email address of the user who owns this transfer config.
  /// Structure is documented below.
  final pulumi.Input<DataTransferConfigEmailPreferences?>? emailPreferences,

  /// Represents the encryption configuration for a transfer.
  /// Structure is documented below.
  final pulumi.Input<DataTransferConfigEncryptionConfiguration?>?
  encryptionConfiguration,

  /// The geographic location where the transfer config should reside.
  /// Examples: US, EU, asia-northeast1. The default value is US.
  final pulumi.Input<String?>? location,

  /// The resource name of the transfer config. Transfer config names have the
  /// form projects/{projectId}/locations/{location}/transferConfigs/{configId}
  /// or projects/{projectId}/transferConfigs/{configId},
  /// where configId is usually a uuid, but this is not required.
  /// The name is ignored when creating a transfer config.
  final pulumi.Input<String?>? name,

  /// Pub/Sub topic where notifications will be sent after transfer runs
  /// associated with this transfer config finish.
  final pulumi.Input<String?>? notificationPubsubTopic,

  /// Parameters specific to each data source. For more information see the bq tab in the 'Setting up a data transfer'
  /// section for each data source. For example the parameters for Cloud Storage transfers are listed here:
  /// https://cloud.google.com/bigquery-transfer/docs/cloud-storage-transfer#bq
  /// **NOTE** : If you are attempting to update a parameter that cannot be updated (due to api limitations) please force recreation of the resource.
  final pulumi.Input<Map<String, String>?>? params,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Data transfer schedule. If the data source does not support a custom
  /// schedule, this should be empty. If it is empty, the default value for
  /// the data source will be used. The specified times are in UTC. Examples
  /// of valid format: 1st,3rd monday of month 15:30, every wed,fri of jan,
  /// jun 13:15, and first sunday of quarter 00:00. See more explanation
  /// about the format here:
  /// https://cloud.google.com/appengine/docs/flexible/python/scheduling-jobs-with-cron-yaml#the_schedule_format
  /// NOTE: The minimum interval time between recurring transfers depends
  /// on the data source; refer to the documentation for your data source.
  final pulumi.Input<String?>? schedule,

  /// Options customizing the data transfer schedule.
  /// Structure is documented below.
  final pulumi.Input<DataTransferConfigScheduleOptions?>? scheduleOptions,

  /// Options customizing the type of data transfer schedule.
  /// Only the event-driven schedule is exposed here; time-based and manual
  /// schedules are configured through the `schedule` and `scheduleOptions`
  /// fields instead. This field cannot be used together with `schedule` or
  /// `scheduleOptions`.
  /// Structure is documented below.
  final pulumi.Input<DataTransferConfigScheduleOptionsV2?>? scheduleOptionsV2,

  /// Different parameters are configured primarily using the the `params` field on this
  /// resource. This block contains the parameters which contain secrets or passwords so that they can be marked
  /// sensitive and hidden from plan output. The name of the field, eg: secret_access_key, will be the key
  /// in the `params` map in the api request.
  /// Credentials may not be specified in both locations and will cause an error. Changing from one location
  /// to a different credential configuration in the config will require an apply to update state.
  /// Structure is documented below.
  final pulumi.Input<DataTransferConfigSensitiveParams?>? sensitiveParams,

  /// Service account email. If this field is set, transfer config will
  /// be created with this service account credentials. It requires that
  /// requesting user calling this API has permissions to act as this service account.
  final pulumi.Input<String?>? serviceAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRefreshWindowDays': ?dataRefreshWindowDays,
      'dataSourceId': ?dataSourceId,
      'deletionPolicy': ?deletionPolicy,
      'destinationDatasetId': ?destinationDatasetId,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'emailPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            DataTransferConfigEmailPreferences,
            Map<String, dynamic>
          >(emailPreferences, (value) => value.toMap()),
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataTransferConfigEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'notificationPubsubTopic': ?notificationPubsubTopic,
      'params': ?params,
      'project': ?project,
      'schedule': ?schedule,
      'scheduleOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DataTransferConfigScheduleOptions,
            Map<String, dynamic>
          >(scheduleOptions, (value) => value.toMap()),
      'scheduleOptionsV2':
          ?pulumi.Input.mapOptionalInputValue<
            DataTransferConfigScheduleOptionsV2,
            Map<String, dynamic>
          >(scheduleOptionsV2, (value) => value.toMap()),
      'sensitiveParams':
          ?pulumi.Input.mapOptionalInputValue<
            DataTransferConfigSensitiveParams,
            Map<String, dynamic>
          >(sensitiveParams, (value) => value.toMap()),
      'serviceAccountName': ?serviceAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRefreshWindowDays: pulumi.decodeOptionalInput(
        map['dataRefreshWindowDays'],
        pulumi.decodeInt,
      ),
      dataSourceId: pulumi.decodeOptionalInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destinationDatasetId: pulumi.decodeOptionalInput(
        map['destinationDatasetId'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailPreferences: pulumi.decodeOptionalObjectInput(
        map['emailPreferences'],
        DataTransferConfigEmailPreferences.fromMap,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        DataTransferConfigEncryptionConfiguration.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationPubsubTopic: pulumi.decodeOptionalInput(
        map['notificationPubsubTopic'],
        pulumi.decodeString,
      ),
      params: pulumi.decodeOptionalInput(
        map['params'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      scheduleOptions: pulumi.decodeOptionalObjectInput(
        map['scheduleOptions'],
        DataTransferConfigScheduleOptions.fromMap,
      ),
      scheduleOptionsV2: pulumi.decodeOptionalObjectInput(
        map['scheduleOptionsV2'],
        DataTransferConfigScheduleOptionsV2.fromMap,
      ),
      sensitiveParams: pulumi.decodeOptionalObjectInput(
        map['sensitiveParams'],
        DataTransferConfigSensitiveParams.fromMap,
      ),
      serviceAccountName: pulumi.decodeOptionalInput(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
