// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetEventDestinationEventDestinationSnsDestination({
  /// ARN of the Amazon SNS topic to publish email events to.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topicArn': topicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
