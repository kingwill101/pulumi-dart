// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionUrlMapPathMatcherPathRuleRouteActionFaultInjectionPolicyAbort({
  /// The HTTP status code used to abort the request.
  /// The value must be between 200 and 599 inclusive.
  required final pulumi.Input<int> httpStatus,

  /// The percentage of traffic (connections/operations/requests) which will be aborted as part of fault injection.
  /// The value must be between 0.0 and 100.0 inclusive.
  required final pulumi.Input<double> percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpStatus': httpStatus,
      'percentage': percentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpStatus: pulumi.decodeInput(map['httpStatus'], pulumi.decodeInt),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
    );
  }
}
