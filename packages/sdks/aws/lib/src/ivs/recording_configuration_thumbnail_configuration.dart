// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordingConfigurationThumbnailConfiguration({
  /// Thumbnail recording mode. Valid values: `DISABLED`, `INTERVAL`.
  final pulumi.Input<String?>? recordingMode,

  /// The targeted thumbnail-generation interval in seconds.
  final pulumi.Input<int?>? targetIntervalSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordingMode': ?recordingMode,
      'targetIntervalSeconds': ?targetIntervalSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordingMode: pulumi.decodeOptionalInput(
        map['recordingMode'],
        pulumi.decodeString,
      ),
      targetIntervalSeconds: pulumi.decodeOptionalInput(
        map['targetIntervalSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
