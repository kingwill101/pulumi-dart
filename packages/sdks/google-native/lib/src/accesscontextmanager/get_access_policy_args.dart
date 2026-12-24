// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1_get_access_policy_args_doc}
/// Arguments for getAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1_get_access_policy_args_doc}
class const GetAccessPolicyArgs({
  required final pulumi.Input<String> accessPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessPolicyId': accessPolicyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
