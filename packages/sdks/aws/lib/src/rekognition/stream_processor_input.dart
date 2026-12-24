// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_processor_input_kinesis_video_stream.dart';

class const StreamProcessorInput({
  /// Kinesis input stream. See `kinesisVideoStream`.
  required final pulumi.Input<StreamProcessorInputKinesisVideoStream>
  kinesisVideoStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisVideoStream':
          pulumi.Input.mapInputValue<
            StreamProcessorInputKinesisVideoStream,
            Map<String, dynamic>
          >(kinesisVideoStream, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisVideoStream: pulumi.decodeObjectInput(
        map['kinesisVideoStream'],
        StreamProcessorInputKinesisVideoStream.fromMap,
      ),
    );
  }
}
