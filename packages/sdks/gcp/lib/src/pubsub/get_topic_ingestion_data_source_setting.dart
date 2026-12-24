// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_topic_ingestion_data_source_setting_aws_kinese.dart';
import 'get_topic_ingestion_data_source_setting_aws_msk.dart';
import 'get_topic_ingestion_data_source_setting_azure_event_hub.dart';
import 'get_topic_ingestion_data_source_setting_cloud_storage.dart';
import 'get_topic_ingestion_data_source_setting_confluent_cloud.dart';
import 'get_topic_ingestion_data_source_setting_platform_logs_setting.dart';

class const GetTopicIngestionDataSourceSetting({
  /// Settings for ingestion from Amazon Kinesis Data Streams.
  required final pulumi.Input<List<GetTopicIngestionDataSourceSettingAwsKinese>>
  awsKineses,

  /// Settings for ingestion from Amazon Managed Streaming for Apache Kafka.
  required final pulumi.Input<List<GetTopicIngestionDataSourceSettingAwsMsk>>
  awsMsks,

  /// Settings for ingestion from Azure Event Hubs.
  required final pulumi.Input<
    List<GetTopicIngestionDataSourceSettingAzureEventHub>
  >
  azureEventHubs,

  /// Settings for ingestion from Cloud Storage.
  required final pulumi.Input<
    List<GetTopicIngestionDataSourceSettingCloudStorage>
  >
  cloudStorages,

  /// Settings for ingestion from Confluent Cloud.
  required final pulumi.Input<
    List<GetTopicIngestionDataSourceSettingConfluentCloud>
  >
  confluentClouds,

  /// Settings for Platform Logs regarding ingestion to Pub/Sub. If unset,
  /// no Platform Logs will be generated.'
  required final pulumi.Input<
    List<GetTopicIngestionDataSourceSettingPlatformLogsSetting>
  >
  platformLogsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsKineses':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingAwsKinese>,
            List<Map<String, dynamic>>
          >(
            awsKineses,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingAwsKinese,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'awsMsks':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingAwsMsk>,
            List<Map<String, dynamic>>
          >(
            awsMsks,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingAwsMsk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureEventHubs':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingAzureEventHub>,
            List<Map<String, dynamic>>
          >(
            azureEventHubs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingAzureEventHub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudStorages':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingCloudStorage>,
            List<Map<String, dynamic>>
          >(
            cloudStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingCloudStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'confluentClouds':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingConfluentCloud>,
            List<Map<String, dynamic>>
          >(
            confluentClouds,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingConfluentCloud,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformLogsSettings':
          pulumi.Input.mapInputValue<
            List<GetTopicIngestionDataSourceSettingPlatformLogsSetting>,
            List<Map<String, dynamic>>
          >(
            platformLogsSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicIngestionDataSourceSettingPlatformLogsSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsKineses: pulumi.decodeInput(
        map['awsKineses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingAwsKinese.fromMap,
        ),
      ),
      awsMsks: pulumi.decodeInput(
        map['awsMsks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingAwsMsk.fromMap,
        ),
      ),
      azureEventHubs: pulumi.decodeInput(
        map['azureEventHubs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingAzureEventHub.fromMap,
        ),
      ),
      cloudStorages: pulumi.decodeInput(
        map['cloudStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingCloudStorage.fromMap,
        ),
      ),
      confluentClouds: pulumi.decodeInput(
        map['confluentClouds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingConfluentCloud.fromMap,
        ),
      ),
      platformLogsSettings: pulumi.decodeInput(
        map['platformLogsSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSettingPlatformLogsSetting.fromMap,
        ),
      ),
    );
  }
}
