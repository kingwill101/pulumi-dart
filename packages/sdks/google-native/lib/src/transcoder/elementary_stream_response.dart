// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audio_stream_response.dart';
import 'text_stream_response.dart';
import 'video_stream_response.dart';

/// Encoding of an input file such as an audio, video, or text track. Elementary streams must be packaged before mapping and sharing between different output formats.
class const ElementaryStreamResponse({
  /// Encoding of an audio stream.
  required final pulumi.Input<AudioStreamResponse> audioStream,

  /// A unique key for this elementary stream.
  required final pulumi.Input<String> key,

  /// Encoding of a text stream. For example, closed captions or subtitles.
  required final pulumi.Input<TextStreamResponse> textStream,

  /// Encoding of a video stream.
  required final pulumi.Input<VideoStreamResponse> videoStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioStream':
          pulumi.Input.mapInputValue<AudioStreamResponse, Map<String, dynamic>>(
            audioStream,
            (value) => value.toMap(),
          ),
      'key': key,
      'textStream':
          pulumi.Input.mapInputValue<TextStreamResponse, Map<String, dynamic>>(
            textStream,
            (value) => value.toMap(),
          ),
      'videoStream':
          pulumi.Input.mapInputValue<VideoStreamResponse, Map<String, dynamic>>(
            videoStream,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioStream: pulumi.decodeObjectInput(
        map['audioStream'],
        AudioStreamResponse.fromMap,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      textStream: pulumi.decodeObjectInput(
        map['textStream'],
        TextStreamResponse.fromMap,
      ),
      videoStream: pulumi.decodeObjectInput(
        map['videoStream'],
        VideoStreamResponse.fromMap,
      ),
    );
  }
}
