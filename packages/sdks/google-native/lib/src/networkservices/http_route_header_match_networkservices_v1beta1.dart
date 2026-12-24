// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_header_match_integer_range_networkservices_v1beta1.dart';

/// Specifies how to select a route rule based on HTTP request headers.
class const HttpRouteHeaderMatchNetworkservicesV1beta1({
  /// The value of the header should match exactly the content of exact_match.
  final pulumi.Input<String?>? exactMatch,

  /// The name of the HTTP header to match against.
  final pulumi.Input<String?>? header,

  /// If specified, the match result will be inverted before checking. Default value is set to false.
  final pulumi.Input<bool?>? invertMatch,

  /// The value of the header must start with the contents of prefix_match.
  final pulumi.Input<String?>? prefixMatch,

  /// A header with header_name must exist. The match takes place whether or not the header has a value.
  final pulumi.Input<bool?>? presentMatch,

  /// If specified, the rule will match if the request header value is within the range.
  final pulumi.Input<HttpRouteHeaderMatchIntegerRangeNetworkservicesV1beta1?>?
  rangeMatch,

  /// The value of the header must match the regular expression specified in regex_match. For regular expression grammar, please see: https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? regexMatch,

  /// The value of the header must end with the contents of suffix_match.
  final pulumi.Input<String?>? suffixMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatch': ?exactMatch,
      'header': ?header,
      'invertMatch': ?invertMatch,
      'prefixMatch': ?prefixMatch,
      'presentMatch': ?presentMatch,
      'rangeMatch':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteHeaderMatchIntegerRangeNetworkservicesV1beta1,
            Map<String, dynamic>
          >(rangeMatch, (value) => value.toMap()),
      'regexMatch': ?regexMatch,
      'suffixMatch': ?suffixMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeString,
      ),
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeString),
      invertMatch: pulumi.decodeOptionalInput(
        map['invertMatch'],
        pulumi.decodeBool,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      presentMatch: pulumi.decodeOptionalInput(
        map['presentMatch'],
        pulumi.decodeBool,
      ),
      rangeMatch: pulumi.decodeOptionalObjectInput(
        map['rangeMatch'],
        HttpRouteHeaderMatchIntegerRangeNetworkservicesV1beta1.fromMap,
      ),
      regexMatch: pulumi.decodeOptionalInput(
        map['regexMatch'],
        pulumi.decodeString,
      ),
      suffixMatch: pulumi.decodeOptionalInput(
        map['suffixMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
