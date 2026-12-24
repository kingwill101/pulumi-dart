// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_fault_injection_policy_abort_response_networkservices_v1beta1.dart';
import 'http_route_fault_injection_policy_delay_response_networkservices_v1beta1.dart';

/// The specification for fault injection introduced into traffic to test the resiliency of clients to destination service failure. As part of fault injection, when clients send requests to a destination, delays can be introduced by client proxy on a percentage of requests before sending those requests to the destination service. Similarly requests can be aborted by client proxy for a percentage of requests.
class const HttpRouteFaultInjectionPolicyResponseNetworkservicesV1beta1({
  /// The specification for aborting to client requests.
  required final pulumi.Input<
    HttpRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1
  >
  abort,

  /// The specification for injecting delay to client requests.
  required final pulumi.Input<
    HttpRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1
  >
  delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          pulumi.Input.mapInputValue<
            HttpRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'delay':
          pulumi.Input.mapInputValue<
            HttpRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(delay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeObjectInput(
        map['abort'],
        HttpRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1
            .fromMap,
      ),
      delay: pulumi.decodeObjectInput(
        map['delay'],
        HttpRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1
            .fromMap,
      ),
    );
  }
}
