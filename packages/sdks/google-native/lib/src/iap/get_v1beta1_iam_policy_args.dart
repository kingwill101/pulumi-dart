// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1beta1_get_v1beta1_iam_policy_args_doc}
/// Arguments for getV1beta1IamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_v1beta1_get_v1beta1_iam_policy_args_doc}
class const GetV1beta1IamPolicyArgs({
  required final pulumi.Input<String> v1beta1Id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'v1beta1Id': v1beta1Id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      v1beta1Id: pulumi.decodeInput(map['v1beta1Id'], pulumi.decodeString),
    );
  }
}
