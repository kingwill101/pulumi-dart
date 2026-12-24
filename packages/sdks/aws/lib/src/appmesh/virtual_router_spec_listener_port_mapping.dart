// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualRouterSpecListenerPortMapping({
  /// Port used for the port mapping.
  required final pulumi.Input<int> port,

  /// Protocol used for the port mapping. Valid values are `http`,`http2`, `tcp` and `grpc`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'protocol': protocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
