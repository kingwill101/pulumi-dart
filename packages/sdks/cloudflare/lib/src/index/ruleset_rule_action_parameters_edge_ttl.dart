// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_edge_ttl_status_code_ttl.dart';

class const RulesetRuleActionParametersEdgeTtl({
  /// The edge TTL (in seconds) if you choose the "overrideOrigin" mode.
  final pulumi.Input<int?>? default_,

  /// The edge TTL mode.
  /// Available values: "respect*origin", "bypass*by*default", "override*origin".
  required final pulumi.Input<String> mode,

  /// A list of TTLs to apply to specific status codes or status code ranges.
  final pulumi.Input<List<RulesetRuleActionParametersEdgeTtlStatusCodeTtl>?>?
  statusCodeTtls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'mode': mode,
      'statusCodeTtls':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersEdgeTtlStatusCodeTtl>,
            List<Map<String, dynamic>>
          >(
            statusCodeTtls,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersEdgeTtlStatusCodeTtl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      statusCodeTtls: pulumi.decodeOptionalInput(
        map['statusCodeTtls'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersEdgeTtlStatusCodeTtl.fromMap,
        ),
      ),
    );
  }
}
