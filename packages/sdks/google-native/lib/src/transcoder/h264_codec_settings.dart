// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// H264 codec settings.
class const H264CodecSettings({
  /// Specifies whether an open Group of Pictures (GOP) structure should be allowed or not. The default is `false`.
  final pulumi.Input<bool?>? allowOpenGop,

  /// Specify the intensity of the adaptive quantizer (AQ). Must be between 0 and 1, where 0 disables the quantizer and 1 maximizes the quantizer. A higher value equals a lower bitrate but smoother image. The default is 0.
  final pulumi.Input<double?>? aqStrength,

  /// The number of consecutive B-frames. Must be greater than or equal to zero. Must be less than H264CodecSettings.gop_frame_count if set. The default is 0.
  final pulumi.Input<int?>? bFrameCount,

  /// Allow B-pyramid for reference frame selection. This may not be supported on all decoders. The default is `false`.
  final pulumi.Input<bool?>? bPyramid,

  /// The video bitrate in bits per second. The minimum value is 1,000. The maximum value is 800,000,000.
  required final pulumi.Input<int> bitrateBps,

  /// Target CRF level. Must be between 10 and 36, where 10 is the highest quality and 36 is the most efficient compression. The default is 21.
  final pulumi.Input<int?>? crfLevel,

  /// Use two-pass encoding strategy to achieve better video quality. H264CodecSettings.rate_control_mode must be `vbr`. The default is `false`.
  final pulumi.Input<bool?>? enableTwoPass,

  /// The entropy coder to use. The default is `cabac`. Supported entropy coders: - `cavlc` - `cabac`
  final pulumi.Input<String?>? entropyCoder,

  /// The target video frame rate in frames per second (FPS). Must be less than or equal to 120. Will default to the input frame rate if larger than the input frame rate. The API will generate an output FPS that is divisible by the input FPS, and smaller or equal to the target FPS. See [Calculating frame rate](https://cloud.google.com/transcoder/docs/concepts/frame-rate) for more information.
  required final pulumi.Input<double> frameRate,

  /// Select the GOP size based on the specified duration. The default is `3s`. Note that `gopDuration` must be less than or equal to [`segmentDuration`](#SegmentSettings), and [`segmentDuration`](#SegmentSettings) must be divisible by `gopDuration`.
  final pulumi.Input<String?>? gopDuration,

  /// Select the GOP size based on the specified frame count. Must be greater than zero.
  final pulumi.Input<int?>? gopFrameCount,

  /// The height of the video in pixels. Must be an even integer. When not specified, the height is adjusted to match the specified width and input aspect ratio. If both are omitted, the input height is used. For portrait videos that contain horizontal ASR and rotation metadata, provide the height, in pixels, per the horizontal ASR. The API calculates the width per the horizontal ASR. The API detects any rotation metadata and swaps the requested height and width for the output.
  final pulumi.Input<int?>? heightPixels,

  /// Pixel format to use. The default is `yuv420p`. Supported pixel formats: - `yuv420p` pixel format - `yuv422p` pixel format - `yuv444p` pixel format - `yuv420p10` 10-bit HDR pixel format - `yuv422p10` 10-bit HDR pixel format - `yuv444p10` 10-bit HDR pixel format - `yuv420p12` 12-bit HDR pixel format - `yuv422p12` 12-bit HDR pixel format - `yuv444p12` 12-bit HDR pixel format
  final pulumi.Input<String?>? pixelFormat,

  /// Enforces the specified codec preset. The default is `veryfast`. The available options are [FFmpeg-compatible](https://trac.ffmpeg.org/wiki/Encode/H.264#Preset). Note that certain values for this field may cause the transcoder to override other fields you set in the `H264CodecSettings` message.
  final pulumi.Input<String?>? preset,

  /// Enforces the specified codec profile. The following profiles are supported: * `baseline` * `main` * `high` (default) The available options are [FFmpeg-compatible](https://trac.ffmpeg.org/wiki/Encode/H.264#Tune). Note that certain values for this field may cause the transcoder to override other fields you set in the `H264CodecSettings` message.
  final pulumi.Input<String?>? profile,

  /// Specify the mode. The default is `vbr`. Supported rate control modes: - `vbr` - variable bitrate - `crf` - constant rate factor
  final pulumi.Input<String?>? rateControlMode,

  /// Enforces the specified codec tune. The available options are [FFmpeg-compatible](https://trac.ffmpeg.org/wiki/Encode/H.264#Tune). Note that certain values for this field may cause the transcoder to override other fields you set in the `H264CodecSettings` message.
  final pulumi.Input<String?>? tune,

  /// Initial fullness of the Video Buffering Verifier (VBV) buffer in bits. Must be greater than zero. The default is equal to 90% of H264CodecSettings.vbv_size_bits.
  final pulumi.Input<int?>? vbvFullnessBits,

  /// Size of the Video Buffering Verifier (VBV) buffer in bits. Must be greater than zero. The default is equal to H264CodecSettings.bitrate_bps.
  final pulumi.Input<int?>? vbvSizeBits,

  /// The width of the video in pixels. Must be an even integer. When not specified, the width is adjusted to match the specified height and input aspect ratio. If both are omitted, the input width is used. For portrait videos that contain horizontal ASR and rotation metadata, provide the width, in pixels, per the horizontal ASR. The API calculates the height per the horizontal ASR. The API detects any rotation metadata and swaps the requested height and width for the output.
  final pulumi.Input<int?>? widthPixels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowOpenGop': ?allowOpenGop,
      'aqStrength': ?aqStrength,
      'bFrameCount': ?bFrameCount,
      'bPyramid': ?bPyramid,
      'bitrateBps': bitrateBps,
      'crfLevel': ?crfLevel,
      'enableTwoPass': ?enableTwoPass,
      'entropyCoder': ?entropyCoder,
      'frameRate': frameRate,
      'gopDuration': ?gopDuration,
      'gopFrameCount': ?gopFrameCount,
      'heightPixels': ?heightPixels,
      'pixelFormat': ?pixelFormat,
      'preset': ?preset,
      'profile': ?profile,
      'rateControlMode': ?rateControlMode,
      'tune': ?tune,
      'vbvFullnessBits': ?vbvFullnessBits,
      'vbvSizeBits': ?vbvSizeBits,
      'widthPixels': ?widthPixels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowOpenGop: pulumi.decodeOptionalInput(
        map['allowOpenGop'],
        pulumi.decodeBool,
      ),
      aqStrength: pulumi.decodeOptionalInput(
        map['aqStrength'],
        pulumi.decodeNumber,
      ),
      bFrameCount: pulumi.decodeOptionalInput(
        map['bFrameCount'],
        pulumi.decodeInt,
      ),
      bPyramid: pulumi.decodeOptionalInput(map['bPyramid'], pulumi.decodeBool),
      bitrateBps: pulumi.decodeInput(map['bitrateBps'], pulumi.decodeInt),
      crfLevel: pulumi.decodeOptionalInput(map['crfLevel'], pulumi.decodeInt),
      enableTwoPass: pulumi.decodeOptionalInput(
        map['enableTwoPass'],
        pulumi.decodeBool,
      ),
      entropyCoder: pulumi.decodeOptionalInput(
        map['entropyCoder'],
        pulumi.decodeString,
      ),
      frameRate: pulumi.decodeInput(map['frameRate'], pulumi.decodeNumber),
      gopDuration: pulumi.decodeOptionalInput(
        map['gopDuration'],
        pulumi.decodeString,
      ),
      gopFrameCount: pulumi.decodeOptionalInput(
        map['gopFrameCount'],
        pulumi.decodeInt,
      ),
      heightPixels: pulumi.decodeOptionalInput(
        map['heightPixels'],
        pulumi.decodeInt,
      ),
      pixelFormat: pulumi.decodeOptionalInput(
        map['pixelFormat'],
        pulumi.decodeString,
      ),
      preset: pulumi.decodeOptionalInput(map['preset'], pulumi.decodeString),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      rateControlMode: pulumi.decodeOptionalInput(
        map['rateControlMode'],
        pulumi.decodeString,
      ),
      tune: pulumi.decodeOptionalInput(map['tune'], pulumi.decodeString),
      vbvFullnessBits: pulumi.decodeOptionalInput(
        map['vbvFullnessBits'],
        pulumi.decodeInt,
      ),
      vbvSizeBits: pulumi.decodeOptionalInput(
        map['vbvSizeBits'],
        pulumi.decodeInt,
      ),
      widthPixels: pulumi.decodeOptionalInput(
        map['widthPixels'],
        pulumi.decodeInt,
      ),
    );
  }
}
