// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audio_response.dart';
import 'color_response.dart';
import 'crop_response.dart';
import 'deblock_response.dart';
import 'deinterlace_response.dart';
import 'denoise_response.dart';
import 'pad_response.dart';

/// Preprocessing configurations.
class const PreprocessingConfigResponse({
  /// Audio preprocessing configuration.
  required final pulumi.Input<AudioResponse> audio,

  /// Color preprocessing configuration.
  required final pulumi.Input<ColorResponse> color,

  /// Specify the video cropping configuration.
  required final pulumi.Input<CropResponse> crop,

  /// Deblock preprocessing configuration.
  required final pulumi.Input<DeblockResponse> deblock,

  /// Specify the video deinterlace configuration.
  required final pulumi.Input<DeinterlaceResponse> deinterlace,

  /// Denoise preprocessing configuration.
  required final pulumi.Input<DenoiseResponse> denoise,

  /// Specify the video pad filter configuration.
  required final pulumi.Input<PadResponse> pad,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio': pulumi.Input.mapInputValue<AudioResponse, Map<String, dynamic>>(
        audio,
        (value) => value.toMap(),
      ),
      'color': pulumi.Input.mapInputValue<ColorResponse, Map<String, dynamic>>(
        color,
        (value) => value.toMap(),
      ),
      'crop': pulumi.Input.mapInputValue<CropResponse, Map<String, dynamic>>(
        crop,
        (value) => value.toMap(),
      ),
      'deblock':
          pulumi.Input.mapInputValue<DeblockResponse, Map<String, dynamic>>(
            deblock,
            (value) => value.toMap(),
          ),
      'deinterlace':
          pulumi.Input.mapInputValue<DeinterlaceResponse, Map<String, dynamic>>(
            deinterlace,
            (value) => value.toMap(),
          ),
      'denoise':
          pulumi.Input.mapInputValue<DenoiseResponse, Map<String, dynamic>>(
            denoise,
            (value) => value.toMap(),
          ),
      'pad': pulumi.Input.mapInputValue<PadResponse, Map<String, dynamic>>(
        pad,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeObjectInput(map['audio'], AudioResponse.fromMap),
      color: pulumi.decodeObjectInput(map['color'], ColorResponse.fromMap),
      crop: pulumi.decodeObjectInput(map['crop'], CropResponse.fromMap),
      deblock: pulumi.decodeObjectInput(
        map['deblock'],
        DeblockResponse.fromMap,
      ),
      deinterlace: pulumi.decodeObjectInput(
        map['deinterlace'],
        DeinterlaceResponse.fromMap,
      ),
      denoise: pulumi.decodeObjectInput(
        map['denoise'],
        DenoiseResponse.fromMap,
      ),
      pad: pulumi.decodeObjectInput(map['pad'], PadResponse.fromMap),
    );
  }
}
