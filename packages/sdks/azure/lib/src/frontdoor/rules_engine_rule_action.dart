// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_rule_action_request_header.dart';
import 'rules_engine_rule_action_response_header.dart';

class const RulesEngineRuleAction({
  /// A `requestHeader` block as defined below.
  final pulumi.Input<List<RulesEngineRuleActionRequestHeader>?>? requestHeaders,

  /// A `responseHeader` block as defined below.
  final pulumi.Input<List<RulesEngineRuleActionResponseHeader>?>?
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineRuleActionRequestHeader>,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  RulesEngineRuleActionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineRuleActionResponseHeader>,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  RulesEngineRuleActionResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesEngineRuleActionRequestHeader.fromMap,
        ),
      ),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesEngineRuleActionResponseHeader.fromMap,
        ),
      ),
    );
  }
}
