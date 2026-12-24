// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleHeaderActionResponseHeaderToRemove({
  /// Headers to remove from the response prior to sending it back to the client.
  /// Response headers are only sent to the client, and do not have an effect on the cache serving the response.
  required final pulumi.Input<String> headerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'headerName': headerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
    );
  }
}
