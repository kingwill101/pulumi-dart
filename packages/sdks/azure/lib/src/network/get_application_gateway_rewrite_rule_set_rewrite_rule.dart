// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_rewrite_rule_set_rewrite_rule_condition.dart';
import 'get_application_gateway_rewrite_rule_set_rewrite_rule_request_header_configuration.dart';
import 'get_application_gateway_rewrite_rule_set_rewrite_rule_response_header_configuration.dart';
import 'get_application_gateway_rewrite_rule_set_rewrite_rule_url.dart';

class const GetApplicationGatewayRewriteRuleSetRewriteRule({
  /// One or more `condition` blocks as defined above.
  required final pulumi.Input<
    List<GetApplicationGatewayRewriteRuleSetRewriteRuleCondition>
  >
  conditions,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// One or more `requestHeaderConfiguration` blocks as defined above.
  required final pulumi.Input<
    List<
      GetApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration
    >
  >
  requestHeaderConfigurations,

  /// One or more `responseHeaderConfiguration` blocks as defined above.
  required final pulumi.Input<
    List<
      GetApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
    >
  >
  responseHeaderConfigurations,

  /// Rule sequence of the Rewrite Rule that determines the order of execution in a set.
  required final pulumi.Input<int> ruleSequence,

  /// One `url` block as defined below
  required final pulumi.Input<
    List<GetApplicationGatewayRewriteRuleSetRewriteRuleUrl>
  >
  urls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayRewriteRuleSetRewriteRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayRewriteRuleSetRewriteRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'requestHeaderConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            responseHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSequence': ruleSequence,
      'urls':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayRewriteRuleSetRewriteRuleUrl>,
            List<Map<String, dynamic>>
          >(
            urls,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayRewriteRuleSetRewriteRuleUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSetRewriteRuleCondition.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requestHeaderConfigurations: pulumi.decodeInput(
        map['requestHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSetRewriteRuleRequestHeaderConfiguration
              .fromMap,
        ),
      ),
      responseHeaderConfigurations: pulumi.decodeInput(
        map['responseHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration
              .fromMap,
        ),
      ),
      ruleSequence: pulumi.decodeInput(map['ruleSequence'], pulumi.decodeInt),
      urls: pulumi.decodeInput(
        map['urls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSetRewriteRuleUrl.fromMap,
        ),
      ),
    );
  }
}
