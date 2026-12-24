// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_status_best_route.dart';
import 'router_status_best_routes_for_router.dart';

/// Result data returned by routerStatus.
class const RouterStatusResult({
  /// List of best `compute#routes` configurations for this router's network. See gcp.compute.Route resource for available attributes.
  final List<RouterStatusBestRoute>? bestRoutes,

  /// List of best `compute#routes` for this specific router. See gcp.compute.Route resource for available attributes.
  final List<RouterStatusBestRoutesForRouter>? bestRoutesForRouters,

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
          pulumi.Input.encodeList<RouterStatusBestRoute, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'bestRoutesForRouters': ?switch (bestRoutesForRouters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouterStatusBestRoutesForRouter,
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
            pulumi.decodeObjectList(value, RouterStatusBestRoute.fromMap),
      ),
      bestRoutesForRouters: pulumi.decodeOptional(
        map['bestRoutesForRouters'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterStatusBestRoutesForRouter.fromMap,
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
