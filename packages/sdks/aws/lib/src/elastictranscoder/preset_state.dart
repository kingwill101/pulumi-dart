// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preset_audio.dart';
import 'preset_audio_codec_options.dart';
import 'preset_thumbnails.dart';
import 'preset_video.dart';
import 'preset_video_watermark.dart';

/// Input properties used for looking up and filtering Preset resources.
class const PresetState({
  /// ARN of the Elastic Transcoder Preset.
  final pulumi.Input<String?>? arn,

  /// Audio parameters object (documented below).
  final pulumi.Input<PresetAudio?>? audio,

  /// Codec options for the audio parameters (documented below)
  final pulumi.Input<PresetAudioCodecOptions?>? audioCodecOptions,

  /// The container type for the output file. Valid values are `flac`, `flv`, `fmp4`, `gif`, `mp3`, `mp4`, `mpg`, `mxf`, `oga`, `ogg`, `ts`, and `webm`.
  final pulumi.Input<String?>? container,

  /// A description of the preset (maximum 255 characters)
  final pulumi.Input<String?>? description,

  /// The name of the preset. (maximum 40 characters)
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Thumbnail parameters object (documented below)
  final pulumi.Input<PresetThumbnails?>? thumbnails,
  final pulumi.Input<String?>? type,

  /// Video parameters object (documented below)
  final pulumi.Input<PresetVideo?>? video,

  /// Codec options for the video parameters
  ///
  /// See ["Create Preset"](http://docs.aws.amazon.com/elastictranscoder/latest/developerguide/create-preset.html) in the AWS docs for reference.
  final pulumi.Input<Map<String, String>?>? videoCodecOptions,

  /// Watermark parameters for the video parameters (documented below)
  final pulumi.Input<List<PresetVideoWatermark>?>? videoWatermarks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            PresetAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'audioCodecOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PresetAudioCodecOptions,
            Map<String, dynamic>
          >(audioCodecOptions, (value) => value.toMap()),
      'container': ?container,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'thumbnails':
          ?pulumi.Input.mapOptionalInputValue<
            PresetThumbnails,
            Map<String, dynamic>
          >(thumbnails, (value) => value.toMap()),
      'type': ?type,
      'video':
          ?pulumi.Input.mapOptionalInputValue<
            PresetVideo,
            Map<String, dynamic>
          >(video, (value) => value.toMap()),
      'videoCodecOptions': ?videoCodecOptions,
      'videoWatermarks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PresetVideoWatermark>,
            List<Map<String, dynamic>>
          >(
            videoWatermarks,
            (value) =>
                pulumi.Input.encodeList<
                  PresetVideoWatermark,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        PresetAudio.fromMap,
      ),
      audioCodecOptions: pulumi.decodeOptionalObjectInput(
        map['audioCodecOptions'],
        PresetAudioCodecOptions.fromMap,
      ),
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      thumbnails: pulumi.decodeOptionalObjectInput(
        map['thumbnails'],
        PresetThumbnails.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      video: pulumi.decodeOptionalObjectInput(
        map['video'],
        PresetVideo.fromMap,
      ),
      videoCodecOptions: pulumi.decodeOptionalInput(
        map['videoCodecOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      videoWatermarks: pulumi.decodeOptionalInput(
        map['videoWatermarks'],
        (value) => pulumi.decodeObjectList(value, PresetVideoWatermark.fromMap),
      ),
    );
  }
}
