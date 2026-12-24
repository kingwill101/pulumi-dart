// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for static routes on this HubVnetConnectionConfiguration for static routes on this HubVnetConnection.
class const StaticRoutesConfiggetP2sVpnGatewayP2sVpnConnectionHealthResponse({
  /// Boolean indicating whether static routes on this connection are automatically propagate to route tables which this connection propagates to.
  required final pulumi.Input<bool> propagateStaticRoutes,

  /// Parameter determining whether NVA in spoke vnet is bypassed for traffic with destination in spoke.
  final pulumi.Input<String?>? vnetLocalRouteOverrideCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propagateStaticRoutes': propagateStaticRoutes,
      'vnetLocalRouteOverrideCriteria': ?vnetLocalRouteOverrideCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propagateStaticRoutes: pulumi.decodeInput(
        map['propagateStaticRoutes'],
        pulumi.decodeBool,
      ),
      vnetLocalRouteOverrideCriteria: pulumi.decodeOptionalInput(
        map['vnetLocalRouteOverrideCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
