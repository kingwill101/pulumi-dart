// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings_h264_settings_filter_settings.dart';

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH264Settings({
  /// Enables or disables adaptive quantization.
  final pulumi.Input<String?>? adaptiveQuantization,

  /// Whether AFD values are written into the output stream.
  final pulumi.Input<String?>? afdSignaling,

  /// Average bitrate in bits/second.
  final pulumi.Input<int?>? bitrate,

  /// Percentage of the buffer that should initially be filled.
  final pulumi.Input<int?>? bufFillPct,

  /// Size of the buffer in bits.
  final pulumi.Input<int?>? bufSize,

  /// Whether color space metadata is included in the output.
  final pulumi.Input<String?>? colorMetadata,

  /// Entropy encoding mode.
  final pulumi.Input<String?>? entropyEncoding,

  /// Filters to apply to an encode. See `filterSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettings?
  >?
  filterSettings,

  /// Four-bit AFD value to write on all frames of video in the output stream.
  final pulumi.Input<String?>? fixedAfd,

  /// Makes adjustments within each frame to reduce flicker on the I-frames.
  final pulumi.Input<String?>? flickerAq,

  /// Whether coding is performed on a field basis or on a frame basis.
  final pulumi.Input<String?>? forceFieldPictures,

  /// How the output video frame rate is specified.
  final pulumi.Input<String?>? framerateControl,

  /// Framerate denominator.
  final pulumi.Input<int?>? framerateDenominator,

  /// Framerate numerator.
  final pulumi.Input<int?>? framerateNumerator,

  /// GOP-B reference.
  final pulumi.Input<String?>? gopBReference,

  /// Frequency of closed GOPs.
  final pulumi.Input<int?>? gopClosedCadence,

  /// Number of B-frames between reference frames.
  final pulumi.Input<int?>? gopNumBFrames,

  /// GOP size in units of either frames or seconds per `gopSizeUnits`.
  final pulumi.Input<double?>? gopSize,

  /// Whether `gopSize` is specified in frames or seconds.
  final pulumi.Input<String?>? gopSizeUnits,

  /// H264 level.
  final pulumi.Input<String?>? level,

  /// Amount of lookahead.
  final pulumi.Input<String?>? lookAheadRateControl,

  /// Maximum bitrate, used to accommodate expected spikes in the complexity of the video.
  final pulumi.Input<int?>? maxBitrate,

  /// Minimum interval, in frames, between two I-frames.
  final pulumi.Input<int?>? minIInterval,

  /// Number of reference frames to use.
  final pulumi.Input<int?>? numRefFrames,

  /// How the output pixel aspect ratio is specified.
  final pulumi.Input<String?>? parControl,

  /// Pixel aspect ratio denominator.
  final pulumi.Input<int?>? parDenominator,

  /// Pixel aspect ratio numerator.
  final pulumi.Input<int?>? parNumerator,

  /// H264 profile.
  final pulumi.Input<String?>? profile,

  /// Quality level.
  final pulumi.Input<String?>? qualityLevel,

  /// Target quality for the video encode.
  final pulumi.Input<int?>? qvbrQualityLevel,

  /// Rate control mode.
  final pulumi.Input<String?>? rateControlMode,

  /// Scan type of the output.
  final pulumi.Input<String?>? scanType,

  /// Scene change detection.
  final pulumi.Input<String?>? sceneChangeDetect,

  /// Number of slices per picture.
  final pulumi.Input<int?>? slices,

  /// Softness.
  final pulumi.Input<int?>? softness,

  /// Makes adjustments within each frame based on spatial variation of content complexity.
  final pulumi.Input<String?>? spatialAq,

  /// Subgop length.
  final pulumi.Input<String?>? subgopLength,

  /// Produces a bitstream compliant with SMPTE RP-2027.
  final pulumi.Input<String?>? syntax,

  /// Makes adjustments within each frame based on temporal variation of content complexity.
  final pulumi.Input<String?>? temporalAq,

  /// How timecodes are inserted into the video elementary stream.
  final pulumi.Input<String?>? timecodeInsertion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adaptiveQuantization': ?adaptiveQuantization,
      'afdSignaling': ?afdSignaling,
      'bitrate': ?bitrate,
      'bufFillPct': ?bufFillPct,
      'bufSize': ?bufSize,
      'colorMetadata': ?colorMetadata,
      'entropyEncoding': ?entropyEncoding,
      'filterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettings,
            Map<String, dynamic>
          >(filterSettings, (value) => value.toMap()),
      'fixedAfd': ?fixedAfd,
      'flickerAq': ?flickerAq,
      'forceFieldPictures': ?forceFieldPictures,
      'framerateControl': ?framerateControl,
      'framerateDenominator': ?framerateDenominator,
      'framerateNumerator': ?framerateNumerator,
      'gopBReference': ?gopBReference,
      'gopClosedCadence': ?gopClosedCadence,
      'gopNumBFrames': ?gopNumBFrames,
      'gopSize': ?gopSize,
      'gopSizeUnits': ?gopSizeUnits,
      'level': ?level,
      'lookAheadRateControl': ?lookAheadRateControl,
      'maxBitrate': ?maxBitrate,
      'minIInterval': ?minIInterval,
      'numRefFrames': ?numRefFrames,
      'parControl': ?parControl,
      'parDenominator': ?parDenominator,
      'parNumerator': ?parNumerator,
      'profile': ?profile,
      'qualityLevel': ?qualityLevel,
      'qvbrQualityLevel': ?qvbrQualityLevel,
      'rateControlMode': ?rateControlMode,
      'scanType': ?scanType,
      'sceneChangeDetect': ?sceneChangeDetect,
      'slices': ?slices,
      'softness': ?softness,
      'spatialAq': ?spatialAq,
      'subgopLength': ?subgopLength,
      'syntax': ?syntax,
      'temporalAq': ?temporalAq,
      'timecodeInsertion': ?timecodeInsertion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adaptiveQuantization: pulumi.decodeOptionalInput(
        map['adaptiveQuantization'],
        pulumi.decodeString,
      ),
      afdSignaling: pulumi.decodeOptionalInput(
        map['afdSignaling'],
        pulumi.decodeString,
      ),
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeInt),
      bufFillPct: pulumi.decodeOptionalInput(
        map['bufFillPct'],
        pulumi.decodeInt,
      ),
      bufSize: pulumi.decodeOptionalInput(map['bufSize'], pulumi.decodeInt),
      colorMetadata: pulumi.decodeOptionalInput(
        map['colorMetadata'],
        pulumi.decodeString,
      ),
      entropyEncoding: pulumi.decodeOptionalInput(
        map['entropyEncoding'],
        pulumi.decodeString,
      ),
      filterSettings: pulumi.decodeOptionalObjectInput(
        map['filterSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettings
            .fromMap,
      ),
      fixedAfd: pulumi.decodeOptionalInput(
        map['fixedAfd'],
        pulumi.decodeString,
      ),
      flickerAq: pulumi.decodeOptionalInput(
        map['flickerAq'],
        pulumi.decodeString,
      ),
      forceFieldPictures: pulumi.decodeOptionalInput(
        map['forceFieldPictures'],
        pulumi.decodeString,
      ),
      framerateControl: pulumi.decodeOptionalInput(
        map['framerateControl'],
        pulumi.decodeString,
      ),
      framerateDenominator: pulumi.decodeOptionalInput(
        map['framerateDenominator'],
        pulumi.decodeInt,
      ),
      framerateNumerator: pulumi.decodeOptionalInput(
        map['framerateNumerator'],
        pulumi.decodeInt,
      ),
      gopBReference: pulumi.decodeOptionalInput(
        map['gopBReference'],
        pulumi.decodeString,
      ),
      gopClosedCadence: pulumi.decodeOptionalInput(
        map['gopClosedCadence'],
        pulumi.decodeInt,
      ),
      gopNumBFrames: pulumi.decodeOptionalInput(
        map['gopNumBFrames'],
        pulumi.decodeInt,
      ),
      gopSize: pulumi.decodeOptionalInput(map['gopSize'], pulumi.decodeNumber),
      gopSizeUnits: pulumi.decodeOptionalInput(
        map['gopSizeUnits'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      lookAheadRateControl: pulumi.decodeOptionalInput(
        map['lookAheadRateControl'],
        pulumi.decodeString,
      ),
      maxBitrate: pulumi.decodeOptionalInput(
        map['maxBitrate'],
        pulumi.decodeInt,
      ),
      minIInterval: pulumi.decodeOptionalInput(
        map['minIInterval'],
        pulumi.decodeInt,
      ),
      numRefFrames: pulumi.decodeOptionalInput(
        map['numRefFrames'],
        pulumi.decodeInt,
      ),
      parControl: pulumi.decodeOptionalInput(
        map['parControl'],
        pulumi.decodeString,
      ),
      parDenominator: pulumi.decodeOptionalInput(
        map['parDenominator'],
        pulumi.decodeInt,
      ),
      parNumerator: pulumi.decodeOptionalInput(
        map['parNumerator'],
        pulumi.decodeInt,
      ),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      qualityLevel: pulumi.decodeOptionalInput(
        map['qualityLevel'],
        pulumi.decodeString,
      ),
      qvbrQualityLevel: pulumi.decodeOptionalInput(
        map['qvbrQualityLevel'],
        pulumi.decodeInt,
      ),
      rateControlMode: pulumi.decodeOptionalInput(
        map['rateControlMode'],
        pulumi.decodeString,
      ),
      scanType: pulumi.decodeOptionalInput(
        map['scanType'],
        pulumi.decodeString,
      ),
      sceneChangeDetect: pulumi.decodeOptionalInput(
        map['sceneChangeDetect'],
        pulumi.decodeString,
      ),
      slices: pulumi.decodeOptionalInput(map['slices'], pulumi.decodeInt),
      softness: pulumi.decodeOptionalInput(map['softness'], pulumi.decodeInt),
      spatialAq: pulumi.decodeOptionalInput(
        map['spatialAq'],
        pulumi.decodeString,
      ),
      subgopLength: pulumi.decodeOptionalInput(
        map['subgopLength'],
        pulumi.decodeString,
      ),
      syntax: pulumi.decodeOptionalInput(map['syntax'], pulumi.decodeString),
      temporalAq: pulumi.decodeOptionalInput(
        map['temporalAq'],
        pulumi.decodeString,
      ),
      timecodeInsertion: pulumi.decodeOptionalInput(
        map['timecodeInsertion'],
        pulumi.decodeString,
      ),
    );
  }
}
