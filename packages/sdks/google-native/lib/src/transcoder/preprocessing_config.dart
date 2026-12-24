// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audio.dart';
import 'color.dart';
import 'crop.dart';
import 'deblock.dart';
import 'deinterlace.dart';
import 'denoise.dart';
import 'pad.dart';

/// Preprocessing configurations.
class const PreprocessingConfig({
  /// Audio preprocessing configuration.
  final pulumi.Input<Audio?>? audio,

  /// Color preprocessing configuration.
  final pulumi.Input<Color?>? color,

  /// Specify the video cropping configuration.
  final pulumi.Input<Crop?>? crop,

  /// Deblock preprocessing configuration.
  final pulumi.Input<Deblock?>? deblock,

  /// Specify the video deinterlace configuration.
  final pulumi.Input<Deinterlace?>? deinterlace,

  /// Denoise preprocessing configuration.
  final pulumi.Input<Denoise?>? denoise,

  /// Specify the video pad filter configuration.
  final pulumi.Input<Pad?>? pad,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio': ?pulumi.Input.mapOptionalInputValue<Audio, Map<String, dynamic>>(
        audio,
        (value) => value.toMap(),
      ),
      'color': ?pulumi.Input.mapOptionalInputValue<Color, Map<String, dynamic>>(
        color,
        (value) => value.toMap(),
      ),
      'crop': ?pulumi.Input.mapOptionalInputValue<Crop, Map<String, dynamic>>(
        crop,
        (value) => value.toMap(),
      ),
      'deblock':
          ?pulumi.Input.mapOptionalInputValue<Deblock, Map<String, dynamic>>(
            deblock,
            (value) => value.toMap(),
          ),
      'deinterlace':
          ?pulumi.Input.mapOptionalInputValue<
            Deinterlace,
            Map<String, dynamic>
          >(deinterlace, (value) => value.toMap()),
      'denoise':
          ?pulumi.Input.mapOptionalInputValue<Denoise, Map<String, dynamic>>(
            denoise,
            (value) => value.toMap(),
          ),
      'pad': ?pulumi.Input.mapOptionalInputValue<Pad, Map<String, dynamic>>(
        pad,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(map['audio'], Audio.fromMap),
      color: pulumi.decodeOptionalObjectInput(map['color'], Color.fromMap),
      crop: pulumi.decodeOptionalObjectInput(map['crop'], Crop.fromMap),
      deblock: pulumi.decodeOptionalObjectInput(
        map['deblock'],
        Deblock.fromMap,
      ),
      deinterlace: pulumi.decodeOptionalObjectInput(
        map['deinterlace'],
        Deinterlace.fromMap,
      ),
      denoise: pulumi.decodeOptionalObjectInput(
        map['denoise'],
        Denoise.fromMap,
      ),
      pad: pulumi.decodeOptionalObjectInput(map['pad'], Pad.fromMap),
    );
  }
}
