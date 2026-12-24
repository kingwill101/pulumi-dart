// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecListenerConnectionPoolHttp({
  /// Maximum number of outbound TCP connections Envoy can establish concurrently with all hosts in upstream cluster.
  required final pulumi.Input<int> maxConnections,

  /// Number of overflowing requests after `maxConnections` Envoy will queue to upstream cluster.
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
