// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fmp4_config_response.dart';
import 'segment_settings_response.dart';

/// Multiplexing settings for output stream.
class const MuxStreamResponse({
  /// The container format. The default is `mp4` Supported container formats: - `ts` - `fmp4`- the corresponding file extension is `.m4s` - `mp4` - `vtt` See also: [Supported input and output formats](https://cloud.google.com/transcoder/docs/concepts/supported-input-and-output-formats)
  required final pulumi.Input<String> container,

  /// List of ElementaryStream.key values multiplexed in this stream.
  required final pulumi.Input<List<String>> elementaryStreams,

  /// Identifier of the encryption configuration to use. If omitted, output will be unencrypted.
  required final pulumi.Input<String> encryptionId,

  /// The name of the generated file. The default is MuxStream.key with the extension suffix corresponding to the MuxStream.container. Individual segments also have an incremental 10-digit zero-padded suffix starting from 0 before the extension, such as `mux_stream0000000123.ts`.
  required final pulumi.Input<String> fileName,

  /// Optional. `fmp4` container configuration.
  required final pulumi.Input<Fmp4ConfigResponse> fmp4,

  /// A unique key for this multiplexed stream.
  required final pulumi.Input<String> key,

  /// Segment settings for `ts`, `fmp4` and `vtt`.
  required final pulumi.Input<SegmentSettingsResponse> segmentSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'elementaryStreams': elementaryStreams,
      'encryptionId': encryptionId,
      'fileName': fileName,
      'fmp4':
          pulumi.Input.mapInputValue<Fmp4ConfigResponse, Map<String, dynamic>>(
            fmp4,
            (value) => value.toMap(),
          ),
      'key': key,
      'segmentSettings':
          pulumi.Input.mapInputValue<
            SegmentSettingsResponse,
            Map<String, dynamic>
          >(segmentSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      elementaryStreams: pulumi.decodeInput(
        map['elementaryStreams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryptionId: pulumi.decodeInput(
        map['encryptionId'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      fmp4: pulumi.decodeObjectInput(map['fmp4'], Fmp4ConfigResponse.fromMap),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      segmentSettings: pulumi.decodeObjectInput(
        map['segmentSettings'],
        SegmentSettingsResponse.fromMap,
      ),
    );
  }
}
