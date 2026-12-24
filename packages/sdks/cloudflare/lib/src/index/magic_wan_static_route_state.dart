// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_wan_static_route_scope.dart';

/// Input properties used for looking up and filtering MagicWanStaticRoute resources.
class const MagicWanStaticRouteState({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// When the route was created.
  final pulumi.Input<String?>? createdOn,

  /// An optional human provided description of the static route.
  final pulumi.Input<String?>? description,

  /// When the route was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The next-hop IP Address for the static route.
  final pulumi.Input<String?>? nexthop,

  /// IP Prefix in Classless Inter-Domain Routing format.
  final pulumi.Input<String?>? prefix,

  /// Priority of the static route.
  final pulumi.Input<int?>? priority,

  /// Used only for ECMP routes.
  final pulumi.Input<MagicWanStaticRouteScope?>? scope,

  /// Optional weight of the ECMP scope - if provided.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'modifiedOn': ?modifiedOn,
      'nexthop': ?nexthop,
      'prefix': ?prefix,
      'priority': ?priority,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            MagicWanStaticRouteScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      nexthop: pulumi.decodeOptionalInput(map['nexthop'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        MagicWanStaticRouteScope.fromMap,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
