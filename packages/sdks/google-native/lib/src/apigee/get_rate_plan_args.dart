// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_rate_plan_args_doc}
/// Arguments for getRatePlan.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_rate_plan_args_doc}
class const GetRatePlanArgs({
  required final pulumi.Input<String> apiproductId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> rateplanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiproductId': apiproductId,
      'organizationId': organizationId,
      'rateplanId': rateplanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproductId: pulumi.decodeInput(
        map['apiproductId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      rateplanId: pulumi.decodeInput(map['rateplanId'], pulumi.decodeString),
    );
  }
}
