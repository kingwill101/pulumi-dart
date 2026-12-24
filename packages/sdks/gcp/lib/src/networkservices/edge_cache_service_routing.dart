// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_cache_service_routing_host_rule.dart';
import 'edge_cache_service_routing_path_matcher.dart';

class const EdgeCacheServiceRouting({
  /// The list of hostRules to match against. These rules define which hostnames the EdgeCacheService will match against, and which route configurations apply.
  /// Structure is documented below.
  required final pulumi.Input<List<EdgeCacheServiceRoutingHostRule>> hostRules,

  /// The list of pathMatchers referenced via name by hostRules. PathMatcher is used to match the path portion of the URL when a HostRule matches the URL's host portion.
  /// Structure is documented below.
  required final pulumi.Input<List<EdgeCacheServiceRoutingPathMatcher>>
  pathMatchers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRules':
          pulumi.Input.mapInputValue<
            List<EdgeCacheServiceRoutingHostRule>,
            List<Map<String, dynamic>>
          >(
            hostRules,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheServiceRoutingHostRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pathMatchers':
          pulumi.Input.mapInputValue<
            List<EdgeCacheServiceRoutingPathMatcher>,
            List<Map<String, dynamic>>
          >(
            pathMatchers,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheServiceRoutingPathMatcher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRules: pulumi.decodeInput(
        map['hostRules'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheServiceRoutingHostRule.fromMap,
        ),
      ),
      pathMatchers: pulumi.decodeInput(
        map['pathMatchers'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheServiceRoutingPathMatcher.fromMap,
        ),
      ),
    );
  }
}
