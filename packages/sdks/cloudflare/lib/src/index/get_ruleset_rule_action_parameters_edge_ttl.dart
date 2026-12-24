// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_edge_ttl_status_code_ttl.dart';

class const GetRulesetRuleActionParametersEdgeTtl({
  /// The edge TTL (in seconds) if you choose the "overrideOrigin" mode.
  required final pulumi.Input<int> default_,

  /// The edge TTL mode.
  /// Available values: "respect*origin", "bypass*by*default", "override*origin".
  required final pulumi.Input<String> mode,

  /// A list of TTLs to apply to specific status codes or status code ranges.
  required final pulumi.Input<
    List<GetRulesetRuleActionParametersEdgeTtlStatusCodeTtl>
  >
  statusCodeTtls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': default_,
      'mode': mode,
      'statusCodeTtls':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersEdgeTtlStatusCodeTtl>,
            List<Map<String, dynamic>>
          >(
            statusCodeTtls,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersEdgeTtlStatusCodeTtl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      statusCodeTtls: pulumi.decodeInput(
        map['statusCodeTtls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersEdgeTtlStatusCodeTtl.fromMap,
        ),
      ),
    );
  }
}
