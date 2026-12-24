// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_static_route_route.dart';

/// Result data returned by getMagicWanStaticRoute.
class const GetMagicWanStaticRouteResult({
  /// Identifier
  final String? accountId,

  /// Identifier
  final String? id,
  final GetMagicWanStaticRouteRoute? route,

  /// Identifier
  final String? routeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'route': ?route?.toMap(),
      'routeId': ?routeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      route: pulumi.decodeNullableObject(
        map['route'],
        GetMagicWanStaticRouteRoute.fromMap,
      ),
      routeId: pulumi.decodeOptional(map['routeId'], pulumi.decodeString),
    );
  }
}
