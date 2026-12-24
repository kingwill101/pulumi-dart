// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule_set_rewrite_rule_condition.dart';
import 'application_gateway_rewrite_rule_set_rewrite_rule_request_header_configuration.dart';
import 'application_gateway_rewrite_rule_set_rewrite_rule_response_header_configuration.dart';
import 'application_gateway_rewrite_rule_set_rewrite_rule_url.dart';

class const ApplicationGatewayRewriteRuleSetRewriteRule({
  /// One or more `condition` blocks as defined above.
  final pulumi.Input<
    List<ApplicationGatewayRewriteRuleSetRewriteRuleCondition>?
  >?
  conditions,

  /// Unique name of the rewrite rule block
  required final pulumi.Input<String> name,

  /// One or more `requestHeaderConfiguration` blocks as defined above.
  final pulumi.Input<
    List<ApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration>?
  >?
  requestHeaderConfigurations,

  /// One or more `responseHeaderConfiguration` blocks as defined above.
  final pulumi.Input<
    List<
      ApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
    >?
  >?
  responseHeaderConfigurations,

  /// Rule sequence of the rewrite rule that determines the order of execution in a set.
  required final pulumi.Input<int> ruleSequence,

  /// One `url` block as defined below
  final pulumi.Input<ApplicationGatewayRewriteRuleSetRewriteRuleUrl?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleSetRewriteRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSetRewriteRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'requestHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            responseHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSequence': ruleSequence,
      'url':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayRewriteRuleSetRewriteRuleUrl,
            Map<String, dynamic>
          >(url, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetRewriteRuleCondition.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requestHeaderConfigurations: pulumi.decodeOptionalInput(
        map['requestHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration
              .fromMap,
        ),
      ),
      responseHeaderConfigurations: pulumi.decodeOptionalInput(
        map['responseHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
              .fromMap,
        ),
      ),
      ruleSequence: pulumi.decodeInput(map['ruleSequence'], pulumi.decodeInt),
      url: pulumi.decodeOptionalObjectInput(
        map['url'],
        ApplicationGatewayRewriteRuleSetRewriteRuleUrl.fromMap,
      ),
    );
  }
}
