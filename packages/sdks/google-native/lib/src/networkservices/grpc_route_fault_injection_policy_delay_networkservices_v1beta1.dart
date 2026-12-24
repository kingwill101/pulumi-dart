// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of how client requests are delayed as part of fault injection before being sent to a destination.
class const GrpcRouteFaultInjectionPolicyDelayNetworkservicesV1beta1({
  /// Specify a fixed delay before forwarding the request.
  final pulumi.Input<String?>? fixedDelay,

  /// The percentage of traffic on which delay will be injected. The value must be between [0, 100]
  final pulumi.Input<int?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedDelay': ?fixedDelay,
      'percentage': ?percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedDelay: pulumi.decodeOptionalInput(
        map['fixedDelay'],
        pulumi.decodeString,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
