// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_status_best_route.dart';
import 'get_router_status_best_routes_for_router.dart';

/// Result data returned by getRouterStatus.
class const GetRouterStatusResult({
  /// List of best `compute#routes` configurations for this router's network. See gcp.compute.Route resource for available attributes.
  final List<GetRouterStatusBestRoute>? bestRoutes,

  /// List of best `compute#routes` for this specific router. See gcp.compute.Route resource for available attributes.
  final List<GetRouterStatusBestRoutesForRouter>? bestRoutesForRouters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The network name or resource link to the parent
  /// network of this subnetwork.
  final String? network,
  final String? project,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bestRoutes': ?switch (bestRoutes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouterStatusBestRoute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bestRoutesForRouters': ?switch (bestRoutesForRouters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouterStatusBestRoutesForRouter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bestRoutes: pulumi.decodeOptional(
        map['bestRoutes'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouterStatusBestRoute.fromMap),
      ),
      bestRoutesForRouters: pulumi.decodeOptional(
        map['bestRoutesForRouters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterStatusBestRoutesForRouter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
