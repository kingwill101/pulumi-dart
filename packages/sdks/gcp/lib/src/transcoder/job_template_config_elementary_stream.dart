// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_elementary_stream_audio_stream.dart';
import 'job_template_config_elementary_stream_video_stream.dart';

class const JobTemplateConfigElementaryStream({
  /// Encoding of an audio stream.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigElementaryStreamAudioStream?>?
  audioStream,

  /// A unique key for this atom.
  final pulumi.Input<String?>? key,

  /// Encoding of a video stream.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigElementaryStreamVideoStream?>?
  videoStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioStream':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigElementaryStreamAudioStream,
            Map<String, dynamic>
          >(audioStream, (value) => value.toMap()),
      'key': ?key,
      'videoStream':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigElementaryStreamVideoStream,
            Map<String, dynamic>
          >(videoStream, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioStream: pulumi.decodeOptionalObjectInput(
        map['audioStream'],
        JobTemplateConfigElementaryStreamAudioStream.fromMap,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      videoStream: pulumi.decodeOptionalObjectInput(
        map['videoStream'],
        JobTemplateConfigElementaryStreamVideoStream.fromMap,
      ),
    );
  }
}
