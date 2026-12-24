// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetEventDestinationEventDestinationKinesisFirehoseDestination({
  /// ARN of the Amazon Kinesis Data Firehose stream that the Amazon SES API v2 sends email events to.
  required final pulumi.Input<String> deliveryStreamArn,

  /// ARN of the IAM role that the Amazon SES API v2 uses to send email events to the Amazon Kinesis Data Firehose stream.
  required final pulumi.Input<String> iamRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStreamArn': deliveryStreamArn,
      'iamRoleArn': iamRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStreamArn: pulumi.decodeInput(
        map['deliveryStreamArn'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
    );
  }
}
