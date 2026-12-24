// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_config_elementary_stream_audio_stream.dart';
import 'job_config_elementary_stream_video_stream.dart';

class const JobConfigElementaryStream({
  /// Encoding of an audio stream.
  /// Structure is documented below.
  final pulumi.Input<JobConfigElementaryStreamAudioStream?>? audioStream,

  /// A unique key for this atom.
  final pulumi.Input<String?>? key,

  /// Encoding of a video stream.
  /// Structure is documented below.
  final pulumi.Input<JobConfigElementaryStreamVideoStream?>? videoStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioStream':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfigElementaryStreamAudioStream,
            Map<String, dynamic>
          >(audioStream, (value) => value.toMap()),
      'key': ?key,
      'videoStream':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfigElementaryStreamVideoStream,
            Map<String, dynamic>
          >(videoStream, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioStream: pulumi.decodeOptionalObjectInput(
        map['audioStream'],
        JobConfigElementaryStreamAudioStream.fromMap,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      videoStream: pulumi.decodeOptionalObjectInput(
        map['videoStream'],
        JobConfigElementaryStreamVideoStream.fromMap,
      ),
    );
  }
}
