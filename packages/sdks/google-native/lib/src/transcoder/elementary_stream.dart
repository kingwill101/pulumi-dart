// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audio_stream.dart';
import 'text_stream.dart';
import 'video_stream.dart';

/// Encoding of an input file such as an audio, video, or text track. Elementary streams must be packaged before mapping and sharing between different output formats.
class const ElementaryStream({
  /// Encoding of an audio stream.
  final pulumi.Input<AudioStream?>? audioStream,

  /// A unique key for this elementary stream.
  final pulumi.Input<String?>? key,

  /// Encoding of a text stream. For example, closed captions or subtitles.
  final pulumi.Input<TextStream?>? textStream,

  /// Encoding of a video stream.
  final pulumi.Input<VideoStream?>? videoStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioStream':
          ?pulumi.Input.mapOptionalInputValue<
            AudioStream,
            Map<String, dynamic>
          >(audioStream, (value) => value.toMap()),
      'key': ?key,
      'textStream':
          ?pulumi.Input.mapOptionalInputValue<TextStream, Map<String, dynamic>>(
            textStream,
            (value) => value.toMap(),
          ),
      'videoStream':
          ?pulumi.Input.mapOptionalInputValue<
            VideoStream,
            Map<String, dynamic>
          >(videoStream, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioStream: pulumi.decodeOptionalObjectInput(
        map['audioStream'],
        AudioStream.fromMap,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      textStream: pulumi.decodeOptionalObjectInput(
        map['textStream'],
        TextStream.fromMap,
      ),
      videoStream: pulumi.decodeOptionalObjectInput(
        map['videoStream'],
        VideoStream.fromMap,
      ),
    );
  }
}
