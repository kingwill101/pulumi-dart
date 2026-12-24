// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualGatewaySpecListenerConnectionPoolHttp({
  required final pulumi.Input<int> maxConnections,
  required final pulumi.Input<int> maxPendingRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConnections': maxConnections,
      'maxPendingRequests': maxPendingRequests,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConnections: pulumi.decodeInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxPendingRequests: pulumi.decodeInput(
        map['maxPendingRequests'],
        pulumi.decodeInt,
      ),
    );
  }
}
