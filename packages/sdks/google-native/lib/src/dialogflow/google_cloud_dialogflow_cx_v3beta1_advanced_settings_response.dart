// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_dtmf_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_logging_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_gcs_destination_response.dart';

/// Hierarchical advanced settings for agent/flow/page/fulfillment/parameter. Settings exposed at lower level overrides the settings exposed at higher level. Overriding occurs at the sub-setting level. For example, the playback_interruption_settings at fulfillment level only overrides the playback_interruption_settings at the agent level, leaving other settings at the agent level unchanged. DTMF settings does not override each other. DTMF settings set at different levels define DTMF detections running in parallel. Hierarchy: Agent-&gt;Flow-&gt;Page-&gt;Fulfillment/Parameter.
class const GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse({
  /// If present, incoming audio is exported by Dialogflow to the configured Google Cloud Storage destination. Exposed at the following levels: - Agent level - Flow level
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1GcsDestinationResponse
  >
  audioExportGcsDestination,

  /// Settings for DTMF. Exposed at the following levels: - Agent level - Flow level - Page level - Parameter level.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AdvancedSettingsDtmfSettingsResponse
  >
  dtmfSettings,

  /// Settings for logging. Settings for Dialogflow History, Contact Center messages, StackDriver logs, and speech logging. Exposed at the following levels: - Agent level.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AdvancedSettingsLoggingSettingsResponse
  >
  loggingSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioExportGcsDestination':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1GcsDestinationResponse,
            Map<String, dynamic>
          >(audioExportGcsDestination, (value) => value.toMap()),
      'dtmfSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettingsDtmfSettingsResponse,
            Map<String, dynamic>
          >(dtmfSettings, (value) => value.toMap()),
      'loggingSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettingsLoggingSettingsResponse,
            Map<String, dynamic>
          >(loggingSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioExportGcsDestination: pulumi.decodeObjectInput(
        map['audioExportGcsDestination'],
        GoogleCloudDialogflowCxV3beta1GcsDestinationResponse.fromMap,
      ),
      dtmfSettings: pulumi.decodeObjectInput(
        map['dtmfSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsDtmfSettingsResponse
            .fromMap,
      ),
      loggingSettings: pulumi.decodeObjectInput(
        map['loggingSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsLoggingSettingsResponse
            .fromMap,
      ),
    );
  }
}
