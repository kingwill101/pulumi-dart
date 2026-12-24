// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

/// Specifies the delay introduced by the load balancer before forwarding the request to the backend service as part of fault injection.
class const HttpFaultDelay({
  /// Specifies the value of the fixed delay interval.
  final pulumi.Input<Duration?>? fixedDelay,

  /// The percentage of traffic for connections, operations, or requests for which a delay is introduced as part of fault injection. The value must be from 0.0 to 100.0 inclusive.
  final pulumi.Input<double?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedDelay':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            fixedDelay,
            (value) => value.toMap(),
          ),
      'percentage': ?percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedDelay: pulumi.decodeOptionalObjectInput(
        map['fixedDelay'],
        Duration.fromMap,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
