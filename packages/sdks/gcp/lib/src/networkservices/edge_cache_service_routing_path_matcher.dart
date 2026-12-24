// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_cache_service_routing_path_matcher_route_rule.dart';

class const EdgeCacheServiceRoutingPathMatcher({
  /// A human-readable description of the resource.
  final pulumi.Input<String?>? description,

  /// The name to which this PathMatcher is referred by the HostRule.
  required final pulumi.Input<String> name,

  /// The routeRules to match against. routeRules support advanced routing behaviour, and can match on paths, headers and query parameters, as well as status codes and HTTP methods.
  /// Structure is documented below.
  required final pulumi.Input<List<EdgeCacheServiceRoutingPathMatcherRouteRule>>
  routeRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'routeRules':
          pulumi.Input.mapInputValue<
            List<EdgeCacheServiceRoutingPathMatcherRouteRule>,
            List<Map<String, dynamic>>
          >(
            routeRules,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheServiceRoutingPathMatcherRouteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routeRules: pulumi.decodeInput(
        map['routeRules'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheServiceRoutingPathMatcherRouteRule.fromMap,
        ),
      ),
    );
  }
}
