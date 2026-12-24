// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the Kubernetes Gateway API service mesh configuration.
class const GatewayServiceMeshResponse({
  /// Name of the Kubernetes Deployment whose traffic is managed by the specified HTTPRoute and Service.
  required final pulumi.Input<String> deployment,

  /// Name of the Gateway API HTTPRoute.
  required final pulumi.Input<String> httpRoute,

  /// Optional. The time to wait for route updates to propagate. The maximum configurable time is 3 hours, in seconds format. If unspecified, there is no wait time.
  required final pulumi.Input<String> routeUpdateWaitTime,

  /// Name of the Kubernetes Service.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment': deployment,
      'httpRoute': httpRoute,
      'routeUpdateWaitTime': routeUpdateWaitTime,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeInput(map['deployment'], pulumi.decodeString),
      httpRoute: pulumi.decodeInput(map['httpRoute'], pulumi.decodeString),
      routeUpdateWaitTime: pulumi.decodeInput(
        map['routeUpdateWaitTime'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
