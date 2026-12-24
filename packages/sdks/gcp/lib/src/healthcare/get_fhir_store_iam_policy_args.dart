// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_fhir_store_iam_policy_get_fhir_store_iam_policy_args_doc}
/// Arguments for getFhirStoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_fhir_store_iam_policy_get_fhir_store_iam_policy_args_doc}
class const GetFhirStoreIamPolicyArgs({
  /// The FHIR store ID, in the form
  /// `{project_id}/{location_name}/{dataset_name}/{fhir_store_name}` or
  /// `{location_name}/{dataset_name}/{fhir_store_name}`. In the second form, the provider's
  /// project setting will be used as a fallback.
  required final pulumi.Input<String> fhirStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fhirStoreId': fhirStoreId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirStoreId: pulumi.decodeInput(map['fhirStoreId'], pulumi.decodeString),
    );
  }
}
