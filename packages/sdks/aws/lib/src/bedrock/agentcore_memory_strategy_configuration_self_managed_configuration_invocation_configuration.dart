// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationInvocationConfiguration({
  /// S3 bucket name for event payload delivery.
  required final pulumi.Input<String> payloadDeliveryBucketName,

  /// ARN of the SNS topic for job notifications.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payloadDeliveryBucketName': payloadDeliveryBucketName,
      'topicArn': topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payloadDeliveryBucketName: pulumi.decodeInput(
        map['payloadDeliveryBucketName'],
        pulumi.decodeString,
      ),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
