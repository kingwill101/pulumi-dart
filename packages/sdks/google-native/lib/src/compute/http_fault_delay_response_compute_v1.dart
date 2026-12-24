// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_v1.dart';

/// Specifies the delay introduced by the load balancer before forwarding the request to the backend service as part of fault injection.
class const HttpFaultDelayResponseComputeV1({
  /// Specifies the value of the fixed delay interval.
  required final pulumi.Input<DurationResponseComputeV1> fixedDelay,

  /// The percentage of traffic for connections, operations, or requests for which a delay is introduced as part of fault injection. The value must be from 0.0 to 100.0 inclusive.
  required final pulumi.Input<double> percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedDelay':
          pulumi.Input.mapInputValue<
            DurationResponseComputeV1,
            Map<String, dynamic>
          >(fixedDelay, (value) => value.toMap()),
      'percentage': percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedDelay: pulumi.decodeObjectInput(
        map['fixedDelay'],
        DurationResponseComputeV1.fromMap,
      ),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
    );
  }
}
