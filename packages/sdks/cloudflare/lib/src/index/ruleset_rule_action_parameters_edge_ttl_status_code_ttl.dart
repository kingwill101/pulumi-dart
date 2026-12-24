// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_edge_ttl_status_code_ttl_status_code_range.dart';

class const RulesetRuleActionParametersEdgeTtlStatusCodeTtl({
  /// A single status code to apply the TTL to.
  final pulumi.Input<int?>? statusCode,

  /// A range of status codes to apply the TTL to.
  final pulumi.Input<
    RulesetRuleActionParametersEdgeTtlStatusCodeTtlStatusCodeRange?
  >?
  statusCodeRange,

  /// The time to cache the response for (in seconds). A value of 0 is equivalent to setting the cache control header with the value "no-cache". A value of -1 is equivalent to setting the cache control header with the value of "no-store".
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusCode': ?statusCode,
      'statusCodeRange':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersEdgeTtlStatusCodeTtlStatusCodeRange,
            Map<String, dynamic>
          >(statusCodeRange, (value) => value.toMap()),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
      statusCodeRange: pulumi.decodeOptionalObjectInput(
        map['statusCodeRange'],
        RulesetRuleActionParametersEdgeTtlStatusCodeTtlStatusCodeRange.fromMap,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
