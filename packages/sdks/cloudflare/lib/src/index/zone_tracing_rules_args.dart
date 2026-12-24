// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_tracing_rules_rule.dart';

/// {@template pulumi_index_zone_tracing_rules_zone_tracing_rules_args_doc}
/// The set of arguments for ZoneTracingRules.
/// {@endtemplate}
/// {@macro pulumi_index_zone_tracing_rules_zone_tracing_rules_args_doc}
class const ZoneTracingRulesArgs({
  /// Trace rules in evaluation order.
  required final pulumi.Input<List<ZoneTracingRulesRule>> rules,

  /// Specify the zone ID.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<ZoneTracingRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ZoneTracingRulesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ZoneTracingRulesRule.fromMap),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
