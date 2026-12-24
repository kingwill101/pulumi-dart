// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_url_map_path_matcher_route_rule_route_action_fault_injection_policy_delay_fixed_delay.dart';

class const RegionUrlMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelay({
  /// Specifies the value of the fixed delay interval.
  /// Structure is documented below.
  final pulumi.Input<
    RegionUrlMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelayFixedDelay?
  >?
  fixedDelay,

  /// The percentage of traffic (connections/operations/requests) on which delay will be introduced as part of fault injection.
  /// The value must be between 0.0 and 100.0 inclusive.
  final pulumi.Input<double?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedDelay':
          ?pulumi.Input.mapOptionalInputValue<
            RegionUrlMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelayFixedDelay,
            Map<String, dynamic>
          >(fixedDelay, (value) => value.toMap()),
      'percentage': ?percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedDelay: pulumi.decodeOptionalObjectInput(
        map['fixedDelay'],
        RegionUrlMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelayFixedDelay
            .fromMap,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
