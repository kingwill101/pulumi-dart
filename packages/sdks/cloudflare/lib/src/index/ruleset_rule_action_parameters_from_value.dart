// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_from_value_target_url.dart';

class const RulesetRuleActionParametersFromValue({
  /// Whether to keep the query string of the original request.
  final pulumi.Input<bool?>? preserveQueryString,

  /// The status code to use for the redirect.
  final pulumi.Input<int?>? statusCode,

  /// A URL to redirect the request to.
  required final pulumi.Input<RulesetRuleActionParametersFromValueTargetUrl>
  targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preserveQueryString': ?preserveQueryString,
      'statusCode': ?statusCode,
      'targetUrl':
          pulumi.Input.mapInputValue<
            RulesetRuleActionParametersFromValueTargetUrl,
            Map<String, dynamic>
          >(targetUrl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preserveQueryString: pulumi.decodeOptionalInput(
        map['preserveQueryString'],
        pulumi.decodeBool,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
      targetUrl: pulumi.decodeObjectInput(
        map['targetUrl'],
        RulesetRuleActionParametersFromValueTargetUrl.fromMap,
      ),
    );
  }
}
