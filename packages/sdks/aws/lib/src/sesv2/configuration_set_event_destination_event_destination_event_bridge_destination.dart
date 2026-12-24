// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetEventDestinationEventDestinationEventBridgeDestination({
  /// ARN of the Amazon EventBridge bus to publish email events to. Only the default bus is supported.
  required final pulumi.Input<String> eventBusArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventBusArn': eventBusArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventBusArn: pulumi.decodeInput(map['eventBusArn'], pulumi.decodeString),
    );
  }
}
