// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_fault_injection_policy_abort.dart';
import 'http_route_fault_injection_policy_delay.dart';

/// The specification for fault injection introduced into traffic to test the resiliency of clients to destination service failure. As part of fault injection, when clients send requests to a destination, delays can be introduced by client proxy on a percentage of requests before sending those requests to the destination service. Similarly requests can be aborted by client proxy for a percentage of requests.
class const HttpRouteFaultInjectionPolicy({
  /// The specification for aborting to client requests.
  final pulumi.Input<HttpRouteFaultInjectionPolicyAbort?>? abort,

  /// The specification for injecting delay to client requests.
  final pulumi.Input<HttpRouteFaultInjectionPolicyDelay?>? delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteFaultInjectionPolicyAbort,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'delay':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteFaultInjectionPolicyDelay,
            Map<String, dynamic>
          >(delay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeOptionalObjectInput(
        map['abort'],
        HttpRouteFaultInjectionPolicyAbort.fromMap,
      ),
      delay: pulumi.decodeOptionalObjectInput(
        map['delay'],
        HttpRouteFaultInjectionPolicyDelay.fromMap,
      ),
    );
  }
}
