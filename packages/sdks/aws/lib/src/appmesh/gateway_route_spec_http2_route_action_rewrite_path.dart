// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayRouteSpecHttp2RouteActionRewritePath({
  /// Exact query parameter to match on.
  required final pulumi.Input<String> exact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': exact};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(exact: pulumi.decodeInput(map['exact'], pulumi.decodeString));
  }
}
