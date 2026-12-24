// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_logging_setting_audio_recording_config.dart';
import 'app_version_snapshot_app_logging_setting_bigquery_export_setting.dart';
import 'app_version_snapshot_app_logging_setting_cloud_logging_setting.dart';
import 'app_version_snapshot_app_logging_setting_conversation_logging_setting.dart';
import 'app_version_snapshot_app_logging_setting_metric_analysis_setting.dart';
import 'app_version_snapshot_app_logging_setting_redaction_config.dart';

class const AppVersionSnapshotAppLoggingSetting({
  /// (Output)
  /// Configuration for how the audio interactions should be recorded.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppLoggingSettingAudioRecordingConfig>?
  >?
  audioRecordingConfigs,

  /// (Output)
  /// Settings to describe the BigQuery export behaviors for the app.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppLoggingSettingBigqueryExportSetting>?
  >?
  bigqueryExportSettings,

  /// (Output)
  /// Settings to describe the Cloud Logging behaviors for the app.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppLoggingSettingCloudLoggingSetting>?
  >?
  cloudLoggingSettings,

  /// (Output)
  /// Settings to describe the conversation logging behaviors for the app.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppLoggingSettingConversationLoggingSetting>?
  >?
  conversationLoggingSettings,

  /// (Output)
  /// Settings to describe the conversation data collection behaviors for the LLM
  /// analysis pipeline for the app.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppLoggingSettingMetricAnalysisSetting>?
  >?
  metricAnalysisSettings,

  /// (Output)
  /// Configuration to instruct how sensitive data should be handled.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppLoggingSettingRedactionConfig>?>?
  redactionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioRecordingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingAudioRecordingConfig>,
            List<Map<String, dynamic>>
          >(
            audioRecordingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingAudioRecordingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bigqueryExportSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingBigqueryExportSetting>,
            List<Map<String, dynamic>>
          >(
            bigqueryExportSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingBigqueryExportSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudLoggingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingCloudLoggingSetting>,
            List<Map<String, dynamic>>
          >(
            cloudLoggingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingCloudLoggingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conversationLoggingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingConversationLoggingSetting>,
            List<Map<String, dynamic>>
          >(
            conversationLoggingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingConversationLoggingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricAnalysisSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingMetricAnalysisSetting>,
            List<Map<String, dynamic>>
          >(
            metricAnalysisSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingMetricAnalysisSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'redactionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppLoggingSettingRedactionConfig>,
            List<Map<String, dynamic>>
          >(
            redactionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppLoggingSettingRedactionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioRecordingConfigs: pulumi.decodeOptionalInput(
        map['audioRecordingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingAudioRecordingConfig.fromMap,
        ),
      ),
      bigqueryExportSettings: pulumi.decodeOptionalInput(
        map['bigqueryExportSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingBigqueryExportSetting.fromMap,
        ),
      ),
      cloudLoggingSettings: pulumi.decodeOptionalInput(
        map['cloudLoggingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingCloudLoggingSetting.fromMap,
        ),
      ),
      conversationLoggingSettings: pulumi.decodeOptionalInput(
        map['conversationLoggingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingConversationLoggingSetting.fromMap,
        ),
      ),
      metricAnalysisSettings: pulumi.decodeOptionalInput(
        map['metricAnalysisSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingMetricAnalysisSetting.fromMap,
        ),
      ),
      redactionConfigs: pulumi.decodeOptionalInput(
        map['redactionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppLoggingSettingRedactionConfig.fromMap,
        ),
      ),
    );
  }
}
