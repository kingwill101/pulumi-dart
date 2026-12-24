// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TCPSocketAction describes an action based on opening a socket
class const GoogleCloudRunV2TCPSocketActionResponse({
  /// Port number to access on the container. Must be in the range 1 to 65535. If not specified, defaults to the exposed port of the container, which is the value of container.ports[0].containerPort.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(port: pulumi.decodeInput(map['port'], pulumi.decodeInt));
  }
}
