// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeLogConfigurationFirehoseLogDestination({
  /// ARN of the Kinesis Data Firehose delivery stream to which EventBridge delivers the pipe log records.
  required final pulumi.Input<String> deliveryStreamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deliveryStreamArn': deliveryStreamArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStreamArn: pulumi.decodeInput(
        map['deliveryStreamArn'],
        pulumi.decodeString,
      ),
    );
  }
}
