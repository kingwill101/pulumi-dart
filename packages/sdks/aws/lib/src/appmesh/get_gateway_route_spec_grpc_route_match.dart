// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecGrpcRouteMatch({
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'serviceName': serviceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
