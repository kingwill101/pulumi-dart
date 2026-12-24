// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_event_stream_event_stream_args_doc}
/// The set of arguments for EventStream.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_event_stream_event_stream_args_doc}
class const EventStreamArgs({
  /// Application ID.
  required final pulumi.Input<String> applicationId,

  /// ARN of the Amazon Kinesis stream or Firehose delivery stream to which you want to publish events.
  required final pulumi.Input<String> destinationStreamArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role that authorizes AWS End User Messaging to publish events to the stream in your account.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'destinationStreamArn': destinationStreamArn,
      'region': ?region,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      destinationStreamArn: pulumi.decodeInput(
        map['destinationStreamArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
