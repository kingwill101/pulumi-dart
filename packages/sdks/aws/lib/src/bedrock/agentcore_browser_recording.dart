// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_recording_s3_location.dart';

class const AgentcoreBrowserRecording({
  /// Whether to enable recording for browser sessions. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// S3 location where browser session recordings are stored. See `s3Location` below.
  final pulumi.Input<AgentcoreBrowserRecordingS3Location?>? s3Location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      's3Location':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserRecordingS3Location,
            Map<String, dynamic>
          >(s3Location, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      s3Location: pulumi.decodeOptionalObjectInput(
        map['s3Location'],
        AgentcoreBrowserRecordingS3Location.fromMap,
      ),
    );
  }
}
