// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_rule_match_header.dart';
import 'http_route_rule_match_query_parameter.dart';

class const HttpRouteRuleMatch({
  /// The HTTP request path value should exactly match this value.
  final pulumi.Input<String?>? fullPathMatch,

  /// Specifies a list of HTTP request headers to match against.
  /// Structure is documented below.
  final pulumi.Input<List<HttpRouteRuleMatchHeader>?>? headers,

  /// Specifies if prefixMatch and fullPathMatch matches are case sensitive. The default value is false.
  final pulumi.Input<bool?>? ignoreCase,

  /// The HTTP request path value must begin with specified prefixMatch. prefixMatch must begin with a /.
  final pulumi.Input<String?>? prefixMatch,

  /// Specifies a list of query parameters to match against.
  /// Structure is documented below.
  final pulumi.Input<List<HttpRouteRuleMatchQueryParameter>?>? queryParameters,

  /// The HTTP request path value must satisfy the regular expression specified by regexMatch after removing any query parameters and anchor supplied with the original URL. For regular expression grammar, please see https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? regexMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullPathMatch': ?fullPathMatch,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRuleMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteRuleMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreCase': ?ignoreCase,
      'prefixMatch': ?prefixMatch,
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRuleMatchQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteRuleMatchQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regexMatch': ?regexMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullPathMatch: pulumi.decodeOptionalInput(
        map['fullPathMatch'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, HttpRouteRuleMatchHeader.fromMap),
      ),
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteRuleMatchQueryParameter.fromMap,
        ),
      ),
      regexMatch: pulumi.decodeOptionalInput(
        map['regexMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
