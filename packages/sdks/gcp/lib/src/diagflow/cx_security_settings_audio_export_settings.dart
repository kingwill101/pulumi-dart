// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxSecuritySettingsAudioExportSettings({
  /// Filename pattern for exported audio.
  final pulumi.Input<String?>? audioExportPattern,

  /// File format for exported audio file. Currently only in telephony recordings.
  /// * MULAW: G.711 mu-law PCM with 8kHz sample rate.
  /// * MP3: MP3 file format.
  /// * OGG: OGG Vorbis.
  /// Possible values are: `MULAW`, `MP3`, `OGG`.
  final pulumi.Input<String?>? audioFormat,

  /// Enable audio redaction if it is true.
  final pulumi.Input<bool?>? enableAudioRedaction,

  /// Cloud Storage bucket to export audio record to. Setting this field would grant the Storage Object Creator role to the Dialogflow Service Agent. API caller that tries to modify this field should have the permission of storage.buckets.setIamPolicy.
  final pulumi.Input<String?>? gcsBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioExportPattern': ?audioExportPattern,
      'audioFormat': ?audioFormat,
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
      audioFormat: pulumi.decodeOptionalInput(
        map['audioFormat'],
        pulumi.decodeString,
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
