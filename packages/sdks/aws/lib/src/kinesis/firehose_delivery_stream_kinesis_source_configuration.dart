// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamKinesisSourceConfiguration({
  /// Kinesis stream used as the source of the firehose delivery stream.
  required final pulumi.Input<String> kinesisStreamArn,

  /// ARN of the role that provides access to the source Kinesis stream.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisStreamArn': kinesisStreamArn,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisStreamArn: pulumi.decodeInput(
        map['kinesisStreamArn'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
