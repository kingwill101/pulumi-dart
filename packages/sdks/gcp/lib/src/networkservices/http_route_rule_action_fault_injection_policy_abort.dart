// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRouteRuleActionFaultInjectionPolicyAbort({
  /// The HTTP status code used to abort the request.
  final pulumi.Input<int?>? httpStatus,

  /// The percentage of traffic which will be aborted.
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
