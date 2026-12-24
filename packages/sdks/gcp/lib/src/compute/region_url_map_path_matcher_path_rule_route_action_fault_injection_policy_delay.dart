// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_url_map_path_matcher_path_rule_route_action_fault_injection_policy_delay_fixed_delay.dart';

class const RegionUrlMapPathMatcherPathRuleRouteActionFaultInjectionPolicyDelay({
  /// Specifies the value of the fixed delay interval.
  /// Structure is documented below.
  required final pulumi.Input<
    RegionUrlMapPathMatcherPathRuleRouteActionFaultInjectionPolicyDelayFixedDelay
  >
  fixedDelay,

  /// The percentage of traffic (connections/operations/requests) on which delay will be introduced as part of fault injection.
  /// The value must be between 0.0 and 100.0 inclusive.
  required final pulumi.Input<double> percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedDelay':
          pulumi.Input.mapInputValue<
            RegionUrlMapPathMatcherPathRuleRouteActionFaultInjectionPolicyDelayFixedDelay,
            Map<String, dynamic>
          >(fixedDelay, (value) => value.toMap()),
      'percentage': percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedDelay: pulumi.decodeObjectInput(
        map['fixedDelay'],
        RegionUrlMapPathMatcherPathRuleRouteActionFaultInjectionPolicyDelayFixedDelay
            .fromMap,
      ),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
    );
  }
}
