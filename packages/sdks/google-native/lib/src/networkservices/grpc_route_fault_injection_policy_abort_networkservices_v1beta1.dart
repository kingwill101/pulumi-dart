// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of how client requests are aborted as part of fault injection before being sent to a destination.
class const GrpcRouteFaultInjectionPolicyAbortNetworkservicesV1beta1({
  /// The HTTP status code used to abort the request. The value must be between 200 and 599 inclusive.
  final pulumi.Input<int?>? httpStatus,

  /// The percentage of traffic which will be aborted. The value must be between [0, 100]
  final pulumi.Input<int?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpStatus': ?httpStatus,
      'percentage': ?percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpStatus: pulumi.decodeOptionalInput(
        map['httpStatus'],
        pulumi.decodeInt,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
