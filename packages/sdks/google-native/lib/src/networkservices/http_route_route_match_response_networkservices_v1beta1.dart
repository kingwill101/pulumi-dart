// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_header_match_response_networkservices_v1beta1.dart';
import 'http_route_query_parameter_match_response_networkservices_v1beta1.dart';

/// RouteMatch defines specifications used to match requests. If multiple match types are set, this RouteMatch will match if ALL type of matches are matched.
class const HttpRouteRouteMatchResponseNetworkservicesV1beta1({
  /// The HTTP request path value should exactly match this value. Only one of full_path_match, prefix_match, or regex_match should be used.
  required final pulumi.Input<String> fullPathMatch,

  /// Specifies a list of HTTP request headers to match against. ALL of the supplied headers must be matched.
  required final pulumi.Input<
    List<HttpRouteHeaderMatchResponseNetworkservicesV1beta1>
  >
  headers,

  /// Specifies if prefix_match and full_path_match matches are case sensitive. The default value is false.
  required final pulumi.Input<bool> ignoreCase,

  /// The HTTP request path value must begin with specified prefix_match. prefix_match must begin with a /. Only one of full_path_match, prefix_match, or regex_match should be used.
  required final pulumi.Input<String> prefixMatch,

  /// Specifies a list of query parameters to match against. ALL of the query parameters must be matched.
  required final pulumi.Input<
    List<HttpRouteQueryParameterMatchResponseNetworkservicesV1beta1>
  >
  queryParameters,

  /// The HTTP request path value must satisfy the regular expression specified by regex_match after removing any query parameters and anchor supplied with the original URL. For regular expression grammar, please see https://github.com/google/re2/wiki/Syntax Only one of full_path_match, prefix_match, or regex_match should be used.
  required final pulumi.Input<String> regexMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullPathMatch': fullPathMatch,
      'headers':
          pulumi.Input.mapInputValue<
            List<HttpRouteHeaderMatchResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteHeaderMatchResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreCase': ignoreCase,
      'prefixMatch': prefixMatch,
      'queryParameters':
          pulumi.Input.mapInputValue<
            List<HttpRouteQueryParameterMatchResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteQueryParameterMatchResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regexMatch': regexMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullPathMatch: pulumi.decodeInput(
        map['fullPathMatch'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteHeaderMatchResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      ignoreCase: pulumi.decodeInput(map['ignoreCase'], pulumi.decodeBool),
      prefixMatch: pulumi.decodeInput(map['prefixMatch'], pulumi.decodeString),
      queryParameters: pulumi.decodeInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteQueryParameterMatchResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      regexMatch: pulumi.decodeInput(map['regexMatch'], pulumi.decodeString),
    );
  }
}
