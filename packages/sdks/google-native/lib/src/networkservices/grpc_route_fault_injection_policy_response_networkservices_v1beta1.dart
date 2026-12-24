// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_fault_injection_policy_abort_response_networkservices_v1beta1.dart';
import 'grpc_route_fault_injection_policy_delay_response_networkservices_v1beta1.dart';

/// The specification for fault injection introduced into traffic to test the resiliency of clients to destination service failure. As part of fault injection, when clients send requests to a destination, delays can be introduced on a percentage of requests before sending those requests to the destination service. Similarly requests from clients can be aborted by for a percentage of requests.
class const GrpcRouteFaultInjectionPolicyResponseNetworkservicesV1beta1({
  /// The specification for aborting to client requests.
  required final pulumi.Input<
    GrpcRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1
  >
  abort,

  /// The specification for injecting delay to client requests.
  required final pulumi.Input<
    GrpcRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1
  >
  delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          pulumi.Input.mapInputValue<
            GrpcRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'delay':
          pulumi.Input.mapInputValue<
            GrpcRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(delay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeObjectInput(
        map['abort'],
        GrpcRouteFaultInjectionPolicyAbortResponseNetworkservicesV1beta1
            .fromMap,
      ),
      delay: pulumi.decodeObjectInput(
        map['delay'],
        GrpcRouteFaultInjectionPolicyDelayResponseNetworkservicesV1beta1
            .fromMap,
      ),
    );
  }
}
