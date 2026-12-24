// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourceMappingDestinationConfigOnFailure({
  /// ARN of the destination resource, or `kafka://your-topic-name` for Amazon MSK and self-managed Apache Kafka destinations.
  required final pulumi.Input<String> destinationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationArn': destinationArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationArn: pulumi.decodeInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
