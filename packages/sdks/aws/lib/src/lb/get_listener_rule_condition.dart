// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_condition_host_header.dart';
import 'get_listener_rule_condition_http_header.dart';
import 'get_listener_rule_condition_http_request_method.dart';
import 'get_listener_rule_condition_path_pattern.dart';
import 'get_listener_rule_condition_query_string.dart';
import 'get_listener_rule_condition_source_ip.dart';

class const GetListenerRuleCondition({
  /// Host header patterns to match.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleConditionHostHeader>?>? hostHeaders,

  /// HTTP header and values to match.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleConditionHttpHeader>?>? httpHeaders,

  /// Contains a single attribute `values`, which contains a set of HTTP request methods.
  final pulumi.Input<List<GetListenerRuleConditionHttpRequestMethod>?>?
  httpRequestMethods,

  /// Path patterns to compare against the request URL.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleConditionPathPattern>?>? pathPatterns,

  /// Query string parameters to match.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleConditionQueryString>?>? queryStrings,

  /// Source IP address to match.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleConditionSourceIp>?>? sourceIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionHostHeader>,
            List<Map<String, dynamic>>
          >(
            hostHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionHostHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionHttpHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpRequestMethods':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionHttpRequestMethod>,
            List<Map<String, dynamic>>
          >(
            httpRequestMethods,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionHttpRequestMethod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pathPatterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionPathPattern>,
            List<Map<String, dynamic>>
          >(
            pathPatterns,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionPathPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionQueryString>,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionQueryString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionSourceIp>,
            List<Map<String, dynamic>>
          >(
            sourceIps,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionSourceIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostHeaders: pulumi.decodeOptionalInput(
        map['hostHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionHostHeader.fromMap,
        ),
      ),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionHttpHeader.fromMap,
        ),
      ),
      httpRequestMethods: pulumi.decodeOptionalInput(
        map['httpRequestMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionHttpRequestMethod.fromMap,
        ),
      ),
      pathPatterns: pulumi.decodeOptionalInput(
        map['pathPatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionPathPattern.fromMap,
        ),
      ),
      queryStrings: pulumi.decodeOptionalInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionQueryString.fromMap,
        ),
      ),
      sourceIps: pulumi.decodeOptionalInput(
        map['sourceIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionSourceIp.fromMap,
        ),
      ),
    );
  }
}
