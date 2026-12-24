// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_mux_stream_segment_settings.dart';

class const JobTemplateConfigMuxStream({
  /// The container format. The default is `mp4`.
  final pulumi.Input<String?>? container,

  /// List of ElementaryStream.key values multiplexed in this stream.
  final pulumi.Input<List<String>?>? elementaryStreams,

  /// Identifier of the encryption configuration to use.
  final pulumi.Input<String?>? encryptionId,

  /// The name of the generated file.
  final pulumi.Input<String?>? fileName,

  /// A unique key for this multiplexed stream.
  final pulumi.Input<String?>? key,

  /// Segment settings for ts, fmp4 and vtt.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigMuxStreamSegmentSettings?>?
  segmentSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': ?container,
      'elementaryStreams': ?elementaryStreams,
      'encryptionId': ?encryptionId,
      'fileName': ?fileName,
      'key': ?key,
      'segmentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigMuxStreamSegmentSettings,
            Map<String, dynamic>
          >(segmentSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      elementaryStreams: pulumi.decodeOptionalInput(
        map['elementaryStreams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryptionId: pulumi.decodeOptionalInput(
        map['encryptionId'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      segmentSettings: pulumi.decodeOptionalObjectInput(
        map['segmentSettings'],
        JobTemplateConfigMuxStreamSegmentSettings.fromMap,
      ),
    );
  }
}
