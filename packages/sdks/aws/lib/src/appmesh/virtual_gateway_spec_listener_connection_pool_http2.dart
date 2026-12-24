// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualGatewaySpecListenerConnectionPoolHttp2({
  /// Maximum number of inflight requests Envoy can concurrently support across hosts in upstream cluster. Minimum value of `1`.
  required final pulumi.Input<int> maxRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRequests': maxRequests};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRequests: pulumi.decodeInput(map['maxRequests'], pulumi.decodeInt),
    );
  }
}
