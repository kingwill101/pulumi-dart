// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'urlmap_path_matcher_route_rule_route_action_fault_injection_policy_abort.dart';
import 'urlmap_path_matcher_route_rule_route_action_fault_injection_policy_delay.dart';

class const URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicy({
  /// The specification for how client requests are aborted as part of fault injection.
  /// Structure is documented below.
  final pulumi.Input<
    URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyAbort?
  >?
  abort,

  /// The specification for how client requests are delayed as part of fault injection, before being sent to a backend service.
  /// Structure is documented below.
  final pulumi.Input<
    URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelay?
  >?
  delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyAbort,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'delay':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelay,
            Map<String, dynamic>
          >(delay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeOptionalObjectInput(
        map['abort'],
        URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyAbort.fromMap,
      ),
      delay: pulumi.decodeOptionalObjectInput(
        map['delay'],
        URLMapPathMatcherRouteRuleRouteActionFaultInjectionPolicyDelay.fromMap,
      ),
    );
  }
}
