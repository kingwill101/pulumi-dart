// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGroupPortOverride({
  /// Endpoint port that you want a listener port to be mapped to. This is the port on the endpoint, such as the Application Load Balancer or Amazon EC2 instance.
  required final pulumi.Input<int> endpointPort,

  /// Listener port that you want to map to a specific endpoint port. This is the port that user traffic arrives to the Global Accelerator on.
  required final pulumi.Input<int> listenerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointPort': endpointPort,
      'listenerPort': listenerPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointPort: pulumi.decodeInput(map['endpointPort'], pulumi.decodeInt),
      listenerPort: pulumi.decodeInput(map['listenerPort'], pulumi.decodeInt),
    );
  }
}
