// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'h264_codec_settings_response.dart';
import 'h265_codec_settings_response.dart';
import 'vp9_codec_settings_response.dart';

/// Video stream resource.
class const VideoStreamResponse({
  /// H264 codec settings.
  required final pulumi.Input<H264CodecSettingsResponse> h264,

  /// H265 codec settings.
  required final pulumi.Input<H265CodecSettingsResponse> h265,

  /// VP9 codec settings.
  required final pulumi.Input<Vp9CodecSettingsResponse> vp9,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h264':
          pulumi.Input.mapInputValue<
            H264CodecSettingsResponse,
            Map<String, dynamic>
          >(h264, (value) => value.toMap()),
      'h265':
          pulumi.Input.mapInputValue<
            H265CodecSettingsResponse,
            Map<String, dynamic>
          >(h265, (value) => value.toMap()),
      'vp9':
          pulumi.Input.mapInputValue<
            Vp9CodecSettingsResponse,
            Map<String, dynamic>
          >(vp9, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h264: pulumi.decodeObjectInput(
        map['h264'],
        H264CodecSettingsResponse.fromMap,
      ),
      h265: pulumi.decodeObjectInput(
        map['h265'],
        H265CodecSettingsResponse.fromMap,
      ),
      vp9: pulumi.decodeObjectInput(
        map['vp9'],
        Vp9CodecSettingsResponse.fromMap,
      ),
    );
  }
}
