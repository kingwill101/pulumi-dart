// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recorder_recording_mode_recording_mode_override.dart';

class const RecorderRecordingMode({
  /// Default recording frequency. `CONTINUOUS` or `DAILY`.
  final pulumi.Input<String?>? recordingFrequency,

  /// Recording mode overrides. Detailed below.
  final pulumi.Input<RecorderRecordingModeRecordingModeOverride?>?
  recordingModeOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordingFrequency': ?recordingFrequency,
      'recordingModeOverride':
          ?pulumi.Input.mapOptionalInputValue<
            RecorderRecordingModeRecordingModeOverride,
            Map<String, dynamic>
          >(recordingModeOverride, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordingFrequency: pulumi.decodeOptionalInput(
        map['recordingFrequency'],
        pulumi.decodeString,
      ),
      recordingModeOverride: pulumi.decodeOptionalObjectInput(
        map['recordingModeOverride'],
        RecorderRecordingModeRecordingModeOverride.fromMap,
      ),
    );
  }
}
