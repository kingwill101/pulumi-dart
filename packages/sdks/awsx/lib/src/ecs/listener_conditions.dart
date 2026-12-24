// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_condition.dart';
import 'query_string_condition.dart';
import 'string_match.dart';

class const ListenerConditions({
  /// HTTP request headers to match. Every configured header condition must match (AND). Within an
  /// individual condition, any configured value may match (OR).
  final pulumi.Input<List<HeaderCondition>?>? headers,

  /// Hostname patterns or regular expressions matched against the request's Host header. Matching is
  /// case-insensitive
  final pulumi.Input<StringMatch?>? hostnames,

  /// HTTP request methods to match, such as "GET" or "POST". Matching is case-sensitive and requires
  /// an exact match
  final pulumi.Input<List<String>?>? methods,

  /// Path patterns or regular expressions matched against the request URL path. Matching is
  /// case-sensitive and excludes the query string.
  final pulumi.Input<StringMatch?>? pathPatterns,

  /// Query-string key/value patterns to match.
  final pulumi.Input<List<QueryStringCondition>?>? queryStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderCondition>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<HeaderCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'hostnames':
          ?pulumi.Input.mapOptionalInputValue<
            StringMatch,
            Map<String, dynamic>
          >(hostnames, (value) => value.toMap()),
      'methods': ?methods,
      'pathPatterns':
          ?pulumi.Input.mapOptionalInputValue<
            StringMatch,
            Map<String, dynamic>
          >(pathPatterns, (value) => value.toMap()),
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueryStringCondition>,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  QueryStringCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HeaderCondition.fromMap),
      ),
      hostnames: pulumi.decodeOptionalObjectInput(
        map['hostnames'],
        StringMatch.fromMap,
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathPatterns: pulumi.decodeOptionalObjectInput(
        map['pathPatterns'],
        StringMatch.fromMap,
      ),
      queryStrings: pulumi.decodeOptionalInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(value, QueryStringCondition.fromMap),
      ),
    );
  }
}
