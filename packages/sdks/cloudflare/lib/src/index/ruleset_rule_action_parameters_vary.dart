// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_vary_default.dart';
import 'ruleset_rule_action_parameters_vary_headers.dart';

class const RulesetRuleActionParametersVary({
  /// Controls how response Vary headers without a per-header override contribute to the cache key.
  required final pulumi.Input<RulesetRuleActionParametersVaryDefault> default_,

  /// A mapping of lowercase request header names to their vary configuration.
  final pulumi.Input<Map<String, RulesetRuleActionParametersVaryHeaders>?>?
  headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default':
          pulumi.Input.mapInputValue<
            RulesetRuleActionParametersVaryDefault,
            Map<String, dynamic>
          >(default_, (value) => value.toMap()),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, RulesetRuleActionParametersVaryHeaders>,
            Map<String, Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  RulesetRuleActionParametersVaryHeaders,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeObjectInput(
        map['default'],
        RulesetRuleActionParametersVaryDefault.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectMap(
          value,
          RulesetRuleActionParametersVaryHeaders.fromMap,
        ),
      ),
    );
  }
}
