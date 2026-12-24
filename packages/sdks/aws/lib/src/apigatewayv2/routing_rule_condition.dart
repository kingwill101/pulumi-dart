// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_condition_match_base_paths.dart';
import 'routing_rule_condition_match_headers.dart';

class const RoutingRuleCondition({
  /// Base path to be matched. See below.
  final pulumi.Input<RoutingRuleConditionMatchBasePaths?>? matchBasePaths,

  /// Headers to be matched. See below.
  final pulumi.Input<RoutingRuleConditionMatchHeaders?>? matchHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchBasePaths':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingRuleConditionMatchBasePaths,
            Map<String, dynamic>
          >(matchBasePaths, (value) => value.toMap()),
      'matchHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingRuleConditionMatchHeaders,
            Map<String, dynamic>
          >(matchHeaders, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchBasePaths: pulumi.decodeOptionalObjectInput(
        map['matchBasePaths'],
        RoutingRuleConditionMatchBasePaths.fromMap,
      ),
      matchHeaders: pulumi.decodeOptionalObjectInput(
        map['matchHeaders'],
        RoutingRuleConditionMatchHeaders.fromMap,
      ),
    );
  }
}
