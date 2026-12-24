// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventEndpointEventBus({
  /// The ARN of the event bus the endpoint is associated with.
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
