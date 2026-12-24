// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_cache_service_routing_path_matcher_route_rule_route_action_cdn_policy.dart';
import 'edge_cache_service_routing_path_matcher_route_rule_route_action_cors_policy.dart';
import 'edge_cache_service_routing_path_matcher_route_rule_route_action_url_rewrite.dart';

class const EdgeCacheServiceRoutingPathMatcherRouteRuleRouteAction({
  /// The policy to use for defining caching and signed request behaviour for requests that match this route.
  /// Structure is documented below.
  final pulumi.Input<
    EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCdnPolicy?
  >?
  cdnPolicy,

  /// Setting the compression mode to automatic enables dynamic compression for every eligible response.
  /// When dynamic compression is enabled, it is recommended to also set a cache policy to maximize efficiency.
  /// Possible values are: `DISABLED`, `AUTOMATIC`.
  final pulumi.Input<String?>? compressionMode,

  /// CORSPolicy defines Cross-Origin-Resource-Sharing configuration, including which CORS response headers will be set.
  /// Structure is documented below.
  final pulumi.Input<
    EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCorsPolicy?
  >?
  corsPolicy,

  /// The URL rewrite configuration for requests that match this route.
  /// Structure is documented below.
  final pulumi.Input<
    EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionUrlRewrite?
  >?
  urlRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCdnPolicy,
            Map<String, dynamic>
          >(cdnPolicy, (value) => value.toMap()),
      'compressionMode': ?compressionMode,
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCorsPolicy,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'urlRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionUrlRewrite,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnPolicy: pulumi.decodeOptionalObjectInput(
        map['cdnPolicy'],
        EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCdnPolicy.fromMap,
      ),
      compressionMode: pulumi.decodeOptionalInput(
        map['compressionMode'],
        pulumi.decodeString,
      ),
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCorsPolicy
            .fromMap,
      ),
      urlRewrite: pulumi.decodeOptionalObjectInput(
        map['urlRewrite'],
        EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionUrlRewrite
            .fromMap,
      ),
    );
  }
}
