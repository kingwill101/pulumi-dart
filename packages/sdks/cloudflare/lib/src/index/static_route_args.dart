// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_route_scope.dart';

/// {@template pulumi_index_static_route_static_route_args_doc}
/// The set of arguments for StaticRoute.
/// {@endtemplate}
/// {@macro pulumi_index_static_route_static_route_args_doc}
class const StaticRouteArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// An optional human provided description of the static route.
  final pulumi.Input<String?>? description,

  /// The next-hop IP Address for the static route.
  required final pulumi.Input<String> nexthop,

  /// IP Prefix in Classless Inter-Domain Routing format.
  required final pulumi.Input<String> prefix,

  /// Priority of the static route.
  required final pulumi.Input<int> priority,

  /// Used only for ECMP routes.
  final pulumi.Input<StaticRouteScope?>? scope,

  /// Optional weight of the ECMP scope - if provided.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'nexthop': nexthop,
      'prefix': prefix,
      'priority': priority,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            StaticRouteScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      nexthop: pulumi.decodeInput(map['nexthop'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        StaticRouteScope.fromMap,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
