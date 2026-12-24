// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_from_value_target_url.dart';

class const GetRulesetRuleActionParametersFromValue({
  /// Whether to keep the query string of the original request.
  required final pulumi.Input<bool> preserveQueryString,

  /// The status code to use for the redirect.
  required final pulumi.Input<int> statusCode,

  /// A URL to redirect the request to.
  required final pulumi.Input<GetRulesetRuleActionParametersFromValueTargetUrl>
  targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preserveQueryString': preserveQueryString,
      'statusCode': statusCode,
      'targetUrl':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersFromValueTargetUrl,
            Map<String, dynamic>
          >(targetUrl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preserveQueryString: pulumi.decodeInput(
        map['preserveQueryString'],
        pulumi.decodeBool,
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
      targetUrl: pulumi.decodeObjectInput(
        map['targetUrl'],
        GetRulesetRuleActionParametersFromValueTargetUrl.fromMap,
      ),
    );
  }
}
