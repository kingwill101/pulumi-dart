// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_fault_abort_response_compute_beta.dart';
import 'http_fault_delay_response_compute_beta.dart';

/// The specification for fault injection introduced into traffic to test the resiliency of clients to backend service failure. As part of fault injection, when clients send requests to a backend service, delays can be introduced by the load balancer on a percentage of requests before sending those request to the backend service. Similarly requests from clients can be aborted by the load balancer for a percentage of requests.
class const HttpFaultInjectionResponseComputeBeta({
  /// The specification for how client requests are aborted as part of fault injection.
  required final pulumi.Input<HttpFaultAbortResponseComputeBeta> abort,

  /// The specification for how client requests are delayed as part of fault injection, before being sent to a backend service.
  required final pulumi.Input<HttpFaultDelayResponseComputeBeta> delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          pulumi.Input.mapInputValue<
            HttpFaultAbortResponseComputeBeta,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'delay':
          pulumi.Input.mapInputValue<
            HttpFaultDelayResponseComputeBeta,
            Map<String, dynamic>
          >(delay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeObjectInput(
        map['abort'],
        HttpFaultAbortResponseComputeBeta.fromMap,
      ),
      delay: pulumi.decodeObjectInput(
        map['delay'],
        HttpFaultDelayResponseComputeBeta.fromMap,
      ),
    );
  }
}
