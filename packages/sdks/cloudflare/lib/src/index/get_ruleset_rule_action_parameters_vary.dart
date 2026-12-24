// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_vary_default.dart';
import 'get_ruleset_rule_action_parameters_vary_headers.dart';

class const GetRulesetRuleActionParametersVary({
  /// Controls how response Vary headers without a per-header override contribute to the cache key.
  required final pulumi.Input<GetRulesetRuleActionParametersVaryDefault>
  default_,

  /// A mapping of lowercase request header names to their vary configuration.
  required final pulumi.Input<
    Map<String, GetRulesetRuleActionParametersVaryHeaders>
  >
  headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersVaryDefault,
            Map<String, dynamic>
          >(default_, (value) => value.toMap()),
      'headers':
          pulumi.Input.mapInputValue<
            Map<String, GetRulesetRuleActionParametersVaryHeaders>,
            Map<String, Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetRulesetRuleActionParametersVaryHeaders,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeObjectInput(
        map['default'],
        GetRulesetRuleActionParametersVaryDefault.fromMap,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetRulesetRuleActionParametersVaryHeaders.fromMap,
        ),
      ),
    );
  }
}
