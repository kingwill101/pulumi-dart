// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'h264_codec_settings.dart';
import 'h265_codec_settings.dart';
import 'vp9_codec_settings.dart';

/// Video stream resource.
class const VideoStream({
  /// H264 codec settings.
  final pulumi.Input<H264CodecSettings?>? h264,

  /// H265 codec settings.
  final pulumi.Input<H265CodecSettings?>? h265,

  /// VP9 codec settings.
  final pulumi.Input<Vp9CodecSettings?>? vp9,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h264':
          ?pulumi.Input.mapOptionalInputValue<
            H264CodecSettings,
            Map<String, dynamic>
          >(h264, (value) => value.toMap()),
      'h265':
          ?pulumi.Input.mapOptionalInputValue<
            H265CodecSettings,
            Map<String, dynamic>
          >(h265, (value) => value.toMap()),
      'vp9':
          ?pulumi.Input.mapOptionalInputValue<
            Vp9CodecSettings,
            Map<String, dynamic>
          >(vp9, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h264: pulumi.decodeOptionalObjectInput(
        map['h264'],
        H264CodecSettings.fromMap,
      ),
      h265: pulumi.decodeOptionalObjectInput(
        map['h265'],
        H265CodecSettings.fromMap,
      ),
      vp9: pulumi.decodeOptionalObjectInput(
        map['vp9'],
        Vp9CodecSettings.fromMap,
      ),
    );
  }
}
