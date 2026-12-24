// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_workforce_pool_iam_policy_args_doc}
/// Arguments for getWorkforcePoolIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_workforce_pool_iam_policy_args_doc}
class const GetWorkforcePoolIamPolicyArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
