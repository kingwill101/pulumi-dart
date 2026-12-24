// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe the destination for traffic to be routed to.
class const TlsRouteRouteDestinationResponseNetworkservicesV1beta1({
  /// The URL of a BackendService to route traffic to.
  required final pulumi.Input<String> serviceName,

  /// Optional. Specifies the proportion of requests forwareded to the backend referenced by the service_name field. This is computed as: - weight/Sum(weights in destinations) Weights in all destinations does not need to sum up to 100.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceName': serviceName, 'weight': weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
