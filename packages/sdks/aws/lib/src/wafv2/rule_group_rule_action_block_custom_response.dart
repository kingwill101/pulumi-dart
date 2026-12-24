// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_block_custom_response_response_header.dart';

class const RuleGroupRuleActionBlockCustomResponse({
  /// References the response body that you want AWS WAF to return to the web request client. This must reference a `key` defined in a `customResponseBody` block of this resource.
  final pulumi.Input<String?>? customResponseBodyKey,

  /// HTTP status code to return to the client.
  required final pulumi.Input<int> responseCode,

  /// `responseHeader` blocks used to define the HTTP response headers added to the response. See Custom HTTP Header below for details.
  final pulumi.Input<
    List<RuleGroupRuleActionBlockCustomResponseResponseHeader>?
  >?
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponseBodyKey': ?customResponseBodyKey,
      'responseCode': responseCode,
      'responseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleActionBlockCustomResponseResponseHeader>,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleActionBlockCustomResponseResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponseBodyKey: pulumi.decodeOptionalInput(
        map['customResponseBodyKey'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(map['responseCode'], pulumi.decodeInt),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleActionBlockCustomResponseResponseHeader.fromMap,
        ),
      ),
    );
  }
}
