// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings_h265_settings_color_space_settings.dart';
import 'channel_encoder_settings_video_description_codec_settings_h265_settings_filter_settings.dart';
import 'channel_encoder_settings_video_description_codec_settings_h265_settings_timecode_burnin_settings.dart';

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH265Settings({
  /// Enables or disables adaptive quantization.
  final pulumi.Input<String?>? adaptiveQuantization,

  /// Whether AFD values are written into the output stream.
  final pulumi.Input<String?>? afdSignaling,

  /// Whether EML inserts an Alternative Transfer Function SEI message.
  final pulumi.Input<String?>? alternativeTransferFunction,

  /// Average bitrate in bits/second.
  required final pulumi.Input<int> bitrate,

  /// Size of the buffer in bits.
  final pulumi.Input<int?>? bufSize,

  /// Whether color space metadata is included in the output.
  final pulumi.Input<String?>? colorMetadata,

  /// Color metadata for the output. See `colorSpaceSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettings?
  >?
  colorSpaceSettings,

  /// Filters to apply to an encode. See `filterSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsFilterSettings?
  >?
  filterSettings,

  /// Four-bit AFD value to write on all frames of video in the output stream.
  final pulumi.Input<String?>? fixedAfd,

  /// Makes adjustments within each frame to reduce flicker on the I-frames.
  final pulumi.Input<String?>? flickerAq,

  /// Framerate denominator.
  required final pulumi.Input<int> framerateDenominator,

  /// Framerate numerator.
  required final pulumi.Input<int> framerateNumerator,

  /// Frequency of closed GOPs.
  final pulumi.Input<int?>? gopClosedCadence,

  /// GOP size in units of either frames or seconds per `gopSizeUnits`.
  final pulumi.Input<double?>? gopSize,

  /// Whether `gopSize` is specified in frames or seconds.
  final pulumi.Input<String?>? gopSizeUnits,

  /// H265 level.
  final pulumi.Input<String?>? level,

  /// Amount of lookahead.
  final pulumi.Input<String?>? lookAheadRateControl,

  /// Maximum bitrate, used to accommodate expected spikes in the complexity of the video.
  final pulumi.Input<int?>? maxBitrate,

  /// Minimum interval, in frames, between two I-frames.
  final pulumi.Input<int?>? minIInterval,

  /// Sets the minimum QP.
  final pulumi.Input<int?>? minQp,

  /// Enables or disables motion vectors over picture boundaries.
  final pulumi.Input<String?>? mvOverPictureBoundaries,

  /// Enables or disables the motion vector temporal predictor.
  final pulumi.Input<String?>? mvTemporalPredictor,

  /// Pixel aspect ratio denominator.
  final pulumi.Input<int?>? parDenominator,

  /// Pixel aspect ratio numerator.
  final pulumi.Input<int?>? parNumerator,

  /// H265 profile.
  final pulumi.Input<String?>? profile,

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

  /// H265 tier in the output.
  final pulumi.Input<String?>? tier,

  /// Height of tiles.
  final pulumi.Input<int?>? tileHeight,

  /// Enables or disables padding of tiles.
  final pulumi.Input<String?>? tilePadding,

  /// Width of tiles.
  final pulumi.Input<int?>? tileWidth,

  /// Apply a burned-in timecode. See `timecodeBurninSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsTimecodeBurninSettings?
  >?
  timecodeBurninSettings,

  /// How timecodes are inserted into the video elementary stream.
  final pulumi.Input<String?>? timecodeInsertion,

  /// Size of the treeblock.
  final pulumi.Input<String?>? treeblockSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adaptiveQuantization': ?adaptiveQuantization,
      'afdSignaling': ?afdSignaling,
      'alternativeTransferFunction': ?alternativeTransferFunction,
      'bitrate': bitrate,
      'bufSize': ?bufSize,
      'colorMetadata': ?colorMetadata,
      'colorSpaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettings,
            Map<String, dynamic>
          >(colorSpaceSettings, (value) => value.toMap()),
      'filterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsFilterSettings,
            Map<String, dynamic>
          >(filterSettings, (value) => value.toMap()),
      'fixedAfd': ?fixedAfd,
      'flickerAq': ?flickerAq,
      'framerateDenominator': framerateDenominator,
      'framerateNumerator': framerateNumerator,
      'gopClosedCadence': ?gopClosedCadence,
      'gopSize': ?gopSize,
      'gopSizeUnits': ?gopSizeUnits,
      'level': ?level,
      'lookAheadRateControl': ?lookAheadRateControl,
      'maxBitrate': ?maxBitrate,
      'minIInterval': ?minIInterval,
      'minQp': ?minQp,
      'mvOverPictureBoundaries': ?mvOverPictureBoundaries,
      'mvTemporalPredictor': ?mvTemporalPredictor,
      'parDenominator': ?parDenominator,
      'parNumerator': ?parNumerator,
      'profile': ?profile,
      'qvbrQualityLevel': ?qvbrQualityLevel,
      'rateControlMode': ?rateControlMode,
      'scanType': ?scanType,
      'sceneChangeDetect': ?sceneChangeDetect,
      'slices': ?slices,
      'tier': ?tier,
      'tileHeight': ?tileHeight,
      'tilePadding': ?tilePadding,
      'tileWidth': ?tileWidth,
      'timecodeBurninSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsTimecodeBurninSettings,
            Map<String, dynamic>
          >(timecodeBurninSettings, (value) => value.toMap()),
      'timecodeInsertion': ?timecodeInsertion,
      'treeblockSize': ?treeblockSize,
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
      alternativeTransferFunction: pulumi.decodeOptionalInput(
        map['alternativeTransferFunction'],
        pulumi.decodeString,
      ),
      bitrate: pulumi.decodeInput(map['bitrate'], pulumi.decodeInt),
      bufSize: pulumi.decodeOptionalInput(map['bufSize'], pulumi.decodeInt),
      colorMetadata: pulumi.decodeOptionalInput(
        map['colorMetadata'],
        pulumi.decodeString,
      ),
      colorSpaceSettings: pulumi.decodeOptionalObjectInput(
        map['colorSpaceSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettings
            .fromMap,
      ),
      filterSettings: pulumi.decodeOptionalObjectInput(
        map['filterSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsFilterSettings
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
      framerateDenominator: pulumi.decodeInput(
        map['framerateDenominator'],
        pulumi.decodeInt,
      ),
      framerateNumerator: pulumi.decodeInput(
        map['framerateNumerator'],
        pulumi.decodeInt,
      ),
      gopClosedCadence: pulumi.decodeOptionalInput(
        map['gopClosedCadence'],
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
      minQp: pulumi.decodeOptionalInput(map['minQp'], pulumi.decodeInt),
      mvOverPictureBoundaries: pulumi.decodeOptionalInput(
        map['mvOverPictureBoundaries'],
        pulumi.decodeString,
      ),
      mvTemporalPredictor: pulumi.decodeOptionalInput(
        map['mvTemporalPredictor'],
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
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      tileHeight: pulumi.decodeOptionalInput(
        map['tileHeight'],
        pulumi.decodeInt,
      ),
      tilePadding: pulumi.decodeOptionalInput(
        map['tilePadding'],
        pulumi.decodeString,
      ),
      tileWidth: pulumi.decodeOptionalInput(map['tileWidth'], pulumi.decodeInt),
      timecodeBurninSettings: pulumi.decodeOptionalObjectInput(
        map['timecodeBurninSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsTimecodeBurninSettings
            .fromMap,
      ),
      timecodeInsertion: pulumi.decodeOptionalInput(
        map['timecodeInsertion'],
        pulumi.decodeString,
      ),
      treeblockSize: pulumi.decodeOptionalInput(
        map['treeblockSize'],
        pulumi.decodeString,
      ),
    );
  }
}
