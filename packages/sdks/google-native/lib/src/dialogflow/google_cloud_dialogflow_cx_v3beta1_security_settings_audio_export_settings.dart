// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_security_settings_audio_export_settings_audio_format.dart';

/// Settings for exporting audio.
class const GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettings({
  /// Filename pattern for exported audio.
  final pulumi.Input<String?>? audioExportPattern,

  /// File format for exported audio file. Currently only in telephony recordings.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat?
  >?
  audioFormat,

  /// Enable audio redaction if it is true.
  final pulumi.Input<bool?>? enableAudioRedaction,

  /// Cloud Storage bucket to export audio record to. Setting this field would grant the Storage Object Creator role to the Dialogflow Service Agent. API caller that tries to modify this field should have the permission of storage.buckets.setIamPolicy.
  final pulumi.Input<String?>? gcsBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioExportPattern': ?audioExportPattern,
      'audioFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat,
            String
          >(audioFormat, (value) => value.wireValue),
      'enableAudioRedaction': ?enableAudioRedaction,
      'gcsBucket': ?gcsBucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioExportPattern: pulumi.decodeOptionalInput(
        map['audioExportPattern'],
        pulumi.decodeString,
      ),
      audioFormat: pulumi.decodeEnumOptionalInput(
        map['audioFormat'],
        GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat
            .fromValue,
      ),
      enableAudioRedaction: pulumi.decodeOptionalInput(
        map['enableAudioRedaction'],
        pulumi.decodeBool,
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
    );
  }
}
