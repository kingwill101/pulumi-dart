// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Smsvoicev2EventDestinationKinesisFirehoseDestination({
  /// ARN of the Amazon Data Firehose delivery stream that receives the events.
  required final pulumi.Input<String> deliveryStreamArn,

  /// ARN of the IAM role that End User Messaging SMS assumes to write to the delivery stream.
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
