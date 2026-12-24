// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_audio_processing_config.dart';
import 'app_version_snapshot_app_client_certificate_setting.dart';
import 'app_version_snapshot_app_data_store_setting.dart';
import 'app_version_snapshot_app_default_channel_profile.dart';
import 'app_version_snapshot_app_error_handling_setting.dart';
import 'app_version_snapshot_app_evaluation_metrics_threshold.dart';
import 'app_version_snapshot_app_language_setting.dart';
import 'app_version_snapshot_app_logging_setting.dart';
import 'app_version_snapshot_app_model_setting.dart';
import 'app_version_snapshot_app_time_zone_setting.dart';
import 'app_version_snapshot_app_variable_declaration.dart';
import 'app_version_snapshot_app_vpc_sc_setting.dart';

class const AppVersionSnapshotApp({
  /// (Output)
  /// Configuration for how the input and output audio should be processed and
  /// delivered.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppAudioProcessingConfig>?>?
  audioProcessingConfigs,

  /// (Output)
  /// The default client certificate settings for the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppClientCertificateSetting>?>?
  clientCertificateSettings,

  /// (Output)
  /// Timestamp when the toolset was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Data store related settings for the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppDataStoreSetting>?>?
  dataStoreSettings,

  /// (Output)
  /// A ChannelProfile configures the agent's behavior for a specific communication
  /// channel, such as web UI or telephony.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppDefaultChannelProfile>?>?
  defaultChannelProfiles,

  /// (Output)
  /// Number of deployments in the app.
  final pulumi.Input<int?>? deploymentCount,

  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// Settings to describe how errors should be handled in the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppErrorHandlingSetting>?>?
  errorHandlingSettings,

  /// (Output)
  /// ETag used to ensure the object hasn't changed during a read-modify-write
  /// operation. If the etag is empty, the update will overwrite any concurrent
  /// changes.
  final pulumi.Input<String?>? etag,

  /// (Output)
  /// Threshold settings for metrics in an Evaluation.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppEvaluationMetricsThreshold>?>?
  evaluationMetricsThresholds,

  /// (Output)
  /// Instructions for all the agents in the app.
  /// You can use this instruction to set up a stable identity or personality
  /// across all the agents.
  final pulumi.Input<String?>? globalInstruction,

  /// (Output)
  /// List of guardrails for the app.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/guardrails/{guardrail}`
  final pulumi.Input<List<String>?>? guardrails,

  /// (Output)
  /// Language settings of the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppLanguageSetting>?>?
  languageSettings,

  /// (Output)
  /// Settings to describe the logging behaviors for the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppLoggingSetting>?>?
  loggingSettings,

  /// (Output)
  /// Metadata about the app. This field can be used to store additional
  /// information relevant to the app's details or intended usages.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// (Output)
  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppModelSetting>?>? modelSettings,

  /// (Output)
  /// Identifier. The unique identifier of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? name,

  /// (Output)
  /// The root agent is the entry point of the app.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  final pulumi.Input<String?>? rootAgent,

  /// (Output)
  /// TimeZone settings of the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppTimeZoneSetting>?>?
  timeZoneSettings,

  /// (Output)
  /// Timestamp when the toolset was last updated.
  final pulumi.Input<String?>? updateTime,

  /// (Output)
  /// The declarations of the variables.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppVariableDeclaration>?>?
  variableDeclarations,

  /// (Output)
  /// VPC-SC settings for the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppVpcScSetting>?>? vpcScSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioProcessingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppAudioProcessingConfig>,
            List<Map<String, dynamic>>
          >(
            audioProcessingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppAudioProcessingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientCertificateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppClientCertificateSetting>,
            List<Map<String, dynamic>>
          >(
            clientCertificateSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppClientCertificateSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'dataStoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDataStoreSetting>,
            List<Map<String, dynamic>>
          >(
            dataStoreSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDataStoreSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultChannelProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDefaultChannelProfile>,
            List<Map<String, dynamic>>
          >(
            defaultChannelProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDefaultChannelProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentCount': ?deploymentCount,
      'description': ?description,
      'displayName': ?displayName,
      'errorHandlingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppErrorHandlingSetting>,
            List<Map<String, dynamic>>
          >(
            errorHandlingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppErrorHandlingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'evaluationMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppEvaluationMetricsThreshold>,
            List<Map<String, dynamic>>
          >(
            evaluationMetricsThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppEvaluationMetricsThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalInstruction': ?globalInstruction,
      'guardrails': ?guardrails,
      'languageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLanguageSetting>,
            List<Map<String, dynamic>>
          >(
            languageSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLanguageSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSetting>,
            List<Map<String, dynamic>>
          >(
            loggingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata': ?metadata,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppModelSetting>,
            List<Map<String, dynamic>>
          >(
            modelSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppModelSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'rootAgent': ?rootAgent,
      'timeZoneSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppTimeZoneSetting>,
            List<Map<String, dynamic>>
          >(
            timeZoneSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppTimeZoneSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
      'variableDeclarations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppVariableDeclaration>,
            List<Map<String, dynamic>>
          >(
            variableDeclarations,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppVariableDeclaration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcScSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppVpcScSetting>,
            List<Map<String, dynamic>>
          >(
            vpcScSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppVpcScSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioProcessingConfigs: pulumi.decodeOptionalInput(
        map['audioProcessingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppAudioProcessingConfig.fromMap,
        ),
      ),
      clientCertificateSettings: pulumi.decodeOptionalInput(
        map['clientCertificateSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppClientCertificateSetting.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataStoreSettings: pulumi.decodeOptionalInput(
        map['dataStoreSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDataStoreSetting.fromMap,
        ),
      ),
      defaultChannelProfiles: pulumi.decodeOptionalInput(
        map['defaultChannelProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDefaultChannelProfile.fromMap,
        ),
      ),
      deploymentCount: pulumi.decodeOptionalInput(
        map['deploymentCount'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      errorHandlingSettings: pulumi.decodeOptionalInput(
        map['errorHandlingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppErrorHandlingSetting.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      evaluationMetricsThresholds: pulumi.decodeOptionalInput(
        map['evaluationMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppEvaluationMetricsThreshold.fromMap,
        ),
      ),
      globalInstruction: pulumi.decodeOptionalInput(
        map['globalInstruction'],
        pulumi.decodeString,
      ),
      guardrails: pulumi.decodeOptionalInput(
        map['guardrails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      languageSettings: pulumi.decodeOptionalInput(
        map['languageSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLanguageSetting.fromMap,
        ),
      ),
      loggingSettings: pulumi.decodeOptionalInput(
        map['loggingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSetting.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      modelSettings: pulumi.decodeOptionalInput(
        map['modelSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppModelSetting.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rootAgent: pulumi.decodeOptionalInput(
        map['rootAgent'],
        pulumi.decodeString,
      ),
      timeZoneSettings: pulumi.decodeOptionalInput(
        map['timeZoneSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppTimeZoneSetting.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      variableDeclarations: pulumi.decodeOptionalInput(
        map['variableDeclarations'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppVariableDeclaration.fromMap,
        ),
      ),
      vpcScSettings: pulumi.decodeOptionalInput(
        map['vpcScSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppVpcScSetting.fromMap,
        ),
      ),
    );
  }
}
