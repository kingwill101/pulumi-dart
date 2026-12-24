// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_iam_policy_get_iam_policy_args_doc}
/// Arguments for getIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_iam_policy_get_iam_policy_args_doc}
class const GetIamPolicyArgs({
  /// The fully-qualified name of the service account, in the form
  /// `projects/{project}/serviceAccounts/{email}` or `projects/{project}/serviceAccounts/{unique_id}`.
  required final pulumi.Input<String> serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccountId': serviceAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
