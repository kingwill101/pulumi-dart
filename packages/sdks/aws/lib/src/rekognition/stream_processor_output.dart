// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_processor_output_kinesis_data_stream.dart';
import 'stream_processor_output_s3_destination.dart';

class const StreamProcessorOutput({
  /// Amazon Kinesis Data Streams stream to which the Amazon Rekognition stream processor streams the analysis results. See `kinesisDataStream`.
  final pulumi.Input<StreamProcessorOutputKinesisDataStream?>?
  kinesisDataStream,

  /// Amazon S3 bucket location to which Amazon Rekognition publishes the detailed inference results of a video analysis operation. See `s3Destination`.
  final pulumi.Input<StreamProcessorOutputS3Destination?>? s3Destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisDataStream':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorOutputKinesisDataStream,
            Map<String, dynamic>
          >(kinesisDataStream, (value) => value.toMap()),
      's3Destination':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorOutputS3Destination,
            Map<String, dynamic>
          >(s3Destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisDataStream: pulumi.decodeOptionalObjectInput(
        map['kinesisDataStream'],
        StreamProcessorOutputKinesisDataStream.fromMap,
      ),
      s3Destination: pulumi.decodeOptionalObjectInput(
        map['s3Destination'],
        StreamProcessorOutputS3Destination.fromMap,
      ),
    );
  }
}
