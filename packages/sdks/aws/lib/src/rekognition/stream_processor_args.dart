// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_processor_data_sharing_preference.dart';
import 'stream_processor_input.dart';
import 'stream_processor_notification_channel.dart';
import 'stream_processor_output.dart';
import 'stream_processor_regions_of_interest.dart';
import 'stream_processor_settings.dart';
import 'stream_processor_timeouts.dart';

/// {@template pulumi_rekognition_stream_processor_stream_processor_args_doc}
/// The set of arguments for StreamProcessor.
/// {@endtemplate}
/// {@macro pulumi_rekognition_stream_processor_stream_processor_args_doc}
class const StreamProcessorArgs({
  /// See `dataSharingPreference`.
  final pulumi.Input<StreamProcessorDataSharingPreference?>?
  dataSharingPreference,

  /// Input video stream. See `input`.
  required final pulumi.Input<StreamProcessorInput> input,

  /// Optional parameter for label detection stream processors.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the Stream Processor.
  final pulumi.Input<String?>? name,

  /// Amazon Simple Notification Service topic to which Amazon Rekognition publishes the completion status. See `notificationChannel`.
  final pulumi.Input<StreamProcessorNotificationChannel?>? notificationChannel,

  /// Kinesis data stream stream or Amazon S3 bucket location to which Amazon Rekognition Video puts the analysis results. See `output`.
  required final pulumi.Input<StreamProcessorOutput> output,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Locations in the frames where Amazon Rekognition checks for objects or people. See `regionsOfInterest`.
  final pulumi.Input<List<StreamProcessorRegionsOfInterest>?>?
  regionsOfInterests,

  /// Amazon Resource Number (ARN) of the IAM role that allows access to the stream processor. The IAM role provides Rekognition read permissions for a Kinesis stream. It also provides write permissions to an Amazon S3 bucket and Amazon Simple Notification Service topic for a label detection stream processor. This is required for both face search and label detection stream processors.
  required final pulumi.Input<String> roleArn,

  /// Input parameters used in a streaming video analyzed by a stream processor. See `settings`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<StreamProcessorSettings> settings,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<StreamProcessorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSharingPreference':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorDataSharingPreference,
            Map<String, dynamic>
          >(dataSharingPreference, (value) => value.toMap()),
      'input':
          pulumi.Input.mapInputValue<
            StreamProcessorInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'notificationChannel':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorNotificationChannel,
            Map<String, dynamic>
          >(notificationChannel, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            StreamProcessorOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'region': ?region,
      'regionsOfInterests':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamProcessorRegionsOfInterest>,
            List<Map<String, dynamic>>
          >(
            regionsOfInterests,
            (value) =>
                pulumi.Input.encodeList<
                  StreamProcessorRegionsOfInterest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
      'settings':
          pulumi.Input.mapInputValue<
            StreamProcessorSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSharingPreference: pulumi.decodeOptionalObjectInput(
        map['dataSharingPreference'],
        StreamProcessorDataSharingPreference.fromMap,
      ),
      input: pulumi.decodeObjectInput(
        map['input'],
        StreamProcessorInput.fromMap,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationChannel: pulumi.decodeOptionalObjectInput(
        map['notificationChannel'],
        StreamProcessorNotificationChannel.fromMap,
      ),
      output: pulumi.decodeObjectInput(
        map['output'],
        StreamProcessorOutput.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionsOfInterests: pulumi.decodeOptionalInput(
        map['regionsOfInterests'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamProcessorRegionsOfInterest.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        StreamProcessorSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        StreamProcessorTimeouts.fromMap,
      ),
    );
  }
}
