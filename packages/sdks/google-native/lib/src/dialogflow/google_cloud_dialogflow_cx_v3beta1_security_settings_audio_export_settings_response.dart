// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for exporting audio.
class const GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsResponse({
  /// Filename pattern for exported audio.
  required final pulumi.Input<String> audioExportPattern,

  /// File format for exported audio file. Currently only in telephony recordings.
  required final pulumi.Input<String> audioFormat,

  /// Enable audio redaction if it is true.
  required final pulumi.Input<bool> enableAudioRedaction,

  /// Cloud Storage bucket to export audio record to. Setting this field would grant the Storage Object Creator role to the Dialogflow Service Agent. API caller that tries to modify this field should have the permission of storage.buckets.setIamPolicy.
  required final pulumi.Input<String> gcsBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioExportPattern': audioExportPattern,
      'audioFormat': audioFormat,
      'enableAudioRedaction': enableAudioRedaction,
      'gcsBucket': gcsBucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioExportPattern: pulumi.decodeInput(
        map['audioExportPattern'],
        pulumi.decodeString,
      ),
      audioFormat: pulumi.decodeInput(map['audioFormat'], pulumi.decodeString),
      enableAudioRedaction: pulumi.decodeInput(
        map['enableAudioRedaction'],
        pulumi.decodeBool,
      ),
      gcsBucket: pulumi.decodeInput(map['gcsBucket'], pulumi.decodeString),
    );
  }
}
