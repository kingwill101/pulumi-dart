// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_cache_service_routing_path_matcher_route_rule_match_rule_header_match.dart';
import 'edge_cache_service_routing_path_matcher_route_rule_match_rule_query_parameter_match.dart';

class const EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRule({
  /// For satisfying the matchRule condition, the path of the request must exactly match the value specified in fullPathMatch after removing any query parameters and anchor that may be part of the original URL.
  final pulumi.Input<String?>? fullPathMatch,

  /// Specifies a list of header match criteria, all of which must match corresponding headers in the request.
  /// Structure is documented below.
  final pulumi.Input<
    List<EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleHeaderMatch>?
  >?
  headerMatches,

  /// Specifies that prefixMatch and fullPathMatch matches are case sensitive.
  final pulumi.Input<bool?>? ignoreCase,

  /// For satisfying the matchRule condition, the path of the request
  /// must match the wildcard pattern specified in pathTemplateMatch
  /// after removing any query parameters and anchor that may be part
  /// of the original URL.
  /// pathTemplateMatch must be between 1 and 255 characters
  /// (inclusive).  The pattern specified by pathTemplateMatch may
  /// have at most 5 wildcard operators and at most 5 variable
  /// captures in total.
  final pulumi.Input<String?>? pathTemplateMatch,

  /// For satisfying the matchRule condition, the request's path must begin with the specified prefixMatch. prefixMatch must begin with a /.
  final pulumi.Input<String?>? prefixMatch,

  /// Specifies a list of query parameter match criteria, all of which must match corresponding query parameters in the request.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleQueryParameterMatch
    >?
  >?
  queryParameterMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullPathMatch': ?fullPathMatch,
      'headerMatches':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleHeaderMatch
            >,
            List<Map<String, dynamic>>
          >(
            headerMatches,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleHeaderMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreCase': ?ignoreCase,
      'pathTemplateMatch': ?pathTemplateMatch,
      'prefixMatch': ?prefixMatch,
      'queryParameterMatches':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleQueryParameterMatch
            >,
            List<Map<String, dynamic>>
          >(
            queryParameterMatches,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleQueryParameterMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullPathMatch: pulumi.decodeOptionalInput(
        map['fullPathMatch'],
        pulumi.decodeString,
      ),
      headerMatches: pulumi.decodeOptionalInput(
        map['headerMatches'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleHeaderMatch
              .fromMap,
        ),
      ),
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      pathTemplateMatch: pulumi.decodeOptionalInput(
        map['pathTemplateMatch'],
        pulumi.decodeString,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      queryParameterMatches: pulumi.decodeOptionalInput(
        map['queryParameterMatches'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleQueryParameterMatch
              .fromMap,
        ),
      ),
    );
  }
}
