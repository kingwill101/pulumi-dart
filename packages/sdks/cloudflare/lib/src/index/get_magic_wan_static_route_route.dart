// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_static_route_route_scope.dart';

class const GetMagicWanStaticRouteRoute({
  /// When the route was created.
  required final pulumi.Input<String> createdOn,

  /// An optional human provided description of the static route.
  required final pulumi.Input<String> description,

  /// Identifier
  required final pulumi.Input<String> id,

  /// When the route was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The next-hop IP Address for the static route.
  required final pulumi.Input<String> nexthop,

  /// IP Prefix in Classless Inter-Domain Routing format.
  required final pulumi.Input<String> prefix,

  /// Priority of the static route.
  required final pulumi.Input<int> priority,

  /// Used only for ECMP routes.
  required final pulumi.Input<GetMagicWanStaticRouteRouteScope> scope,

  /// Optional weight of the ECMP scope - if provided.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'modifiedOn': modifiedOn,
      'nexthop': nexthop,
      'prefix': prefix,
      'priority': priority,
      'scope':
          pulumi.Input.mapInputValue<
            GetMagicWanStaticRouteRouteScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      nexthop: pulumi.decodeInput(map['nexthop'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      scope: pulumi.decodeObjectInput(
        map['scope'],
        GetMagicWanStaticRouteRouteScope.fromMap,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
