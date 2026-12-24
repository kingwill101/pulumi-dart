// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_consent_store_iam_policy_get_consent_store_iam_policy_args_doc}
/// Arguments for getConsentStoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_consent_store_iam_policy_get_consent_store_iam_policy_args_doc}
class const GetConsentStoreIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> consentStoreId,

  /// Identifies the dataset addressed by this request. Must be in the format
  /// 'projects/{project}/locations/{location}/datasets/{dataset}'
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> dataset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentStoreId': consentStoreId,
      'dataset': dataset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentStoreId: pulumi.decodeInput(
        map['consentStoreId'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
    );
  }
}
