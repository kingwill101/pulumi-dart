// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_hl7_v2_store_iam_policy_get_hl7_v2_store_iam_policy_args_doc}
/// Arguments for getHl7V2StoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_hl7_v2_store_iam_policy_get_hl7_v2_store_iam_policy_args_doc}
class const GetHl7V2StoreIamPolicyArgs({
  /// The HL7v2 store ID, in the form
  /// `{project_id}/{location_name}/{dataset_name}/{hl7_v2_store_name}` or
  /// `{location_name}/{dataset_name}/{hl7_v2_store_name}`. In the second form, the provider's
  /// project setting will be used as a fallback.
  required final pulumi.Input<String> hl7V2StoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hl7V2StoreId': hl7V2StoreId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hl7V2StoreId: pulumi.decodeInput(
        map['hl7V2StoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
