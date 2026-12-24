// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_get_v1_iam_policy_args_doc}
/// Arguments for getV1IamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_get_v1_iam_policy_args_doc}
class const GetV1IamPolicyArgs({required final pulumi.Input<String> v1Id}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'v1Id': v1Id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(v1Id: pulumi.decodeInput(map['v1Id'], pulumi.decodeString));
  }
}
