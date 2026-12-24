// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateConfigElementaryStreamVideoStreamH264({
  /// The video bitrate in bits per second.
  required final pulumi.Input<int> bitrateBps,

  /// Target CRF level. The default is '21'.
  final pulumi.Input<int?>? crfLevel,

  /// The entropy coder to use. The default is 'cabac'.
  final pulumi.Input<String?>? entropyCoder,

  /// The target video frame rate in frames per second (FPS).
  required final pulumi.Input<int> frameRate,

  /// Select the GOP size based on the specified duration. The default is '3s'.
  final pulumi.Input<String?>? gopDuration,

  /// The height of the video in pixels.
  final pulumi.Input<int?>? heightPixels,

  /// HLG color format setting for H264.
  final pulumi.Input<Map<String, dynamic>?>? hlg,

  /// Pixel format to use. The default is 'yuv420p'.
  final pulumi.Input<String?>? pixelFormat,

  /// Enforces the specified codec preset. The default is 'veryfast'.
  final pulumi.Input<String?>? preset,

  /// Enforces the specified codec profile.
  final pulumi.Input<String?>? profile,

  /// Specify the mode. The default is 'vbr'.
  final pulumi.Input<String?>? rateControlMode,

  /// SDR color format setting for H264.
  final pulumi.Input<Map<String, dynamic>?>? sdr,

  /// Initial fullness of the Video Buffering Verifier (VBV) buffer in bits.
  final pulumi.Input<int?>? vbvFullnessBits,

  /// Size of the Video Buffering Verifier (VBV) buffer in bits.
  final pulumi.Input<int?>? vbvSizeBits,

  /// The width of the video in pixels.
  final pulumi.Input<int?>? widthPixels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrateBps': bitrateBps,
      'crfLevel': ?crfLevel,
      'entropyCoder': ?entropyCoder,
      'frameRate': frameRate,
      'gopDuration': ?gopDuration,
      'heightPixels': ?heightPixels,
      'hlg': ?hlg,
      'pixelFormat': ?pixelFormat,
      'preset': ?preset,
      'profile': ?profile,
      'rateControlMode': ?rateControlMode,
      'sdr': ?sdr,
      'vbvFullnessBits': ?vbvFullnessBits,
      'vbvSizeBits': ?vbvSizeBits,
      'widthPixels': ?widthPixels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrateBps: pulumi.decodeInput(map['bitrateBps'], pulumi.decodeInt),
      crfLevel: pulumi.decodeOptionalInput(map['crfLevel'], pulumi.decodeInt),
      entropyCoder: pulumi.decodeOptionalInput(
        map['entropyCoder'],
        pulumi.decodeString,
      ),
      frameRate: pulumi.decodeInput(map['frameRate'], pulumi.decodeInt),
      gopDuration: pulumi.decodeOptionalInput(
        map['gopDuration'],
        pulumi.decodeString,
      ),
      heightPixels: pulumi.decodeOptionalInput(
        map['heightPixels'],
        pulumi.decodeInt,
      ),
      hlg: pulumi.decodeOptionalInput(
        map['hlg'],
        (value) => (value as Map).cast<String, dynamic>(),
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
      sdr: pulumi.decodeOptionalInput(
        map['sdr'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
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
