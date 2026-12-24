// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourceMappingScalingConfig({
  /// Limits the number of concurrent instances that the Amazon SQS event source can invoke. Must be greater than or equal to 2. See [Configuring maximum concurrency for Amazon SQS event sources](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-max-concurrency). You need to raise a [Service Quota Ticket](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html) to increase the concurrency beyond 1000.
  final pulumi.Input<int?>? maximumConcurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maximumConcurrency': ?maximumConcurrency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumConcurrency: pulumi.decodeOptionalInput(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
    );
  }
}
