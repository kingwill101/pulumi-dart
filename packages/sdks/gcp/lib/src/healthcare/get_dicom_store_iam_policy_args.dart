// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_dicom_store_iam_policy_get_dicom_store_iam_policy_args_doc}
/// Arguments for getDicomStoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_dicom_store_iam_policy_get_dicom_store_iam_policy_args_doc}
class const GetDicomStoreIamPolicyArgs({
  /// The DICOM store ID, in the form
  /// `{project_id}/{location_name}/{dataset_name}/{dicom_store_name}` or
  /// `{location_name}/{dataset_name}/{dicom_store_name}`. In the second form, the provider's
  /// project setting will be used as a fallback.
  required final pulumi.Input<String> dicomStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dicomStoreId': dicomStoreId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dicomStoreId: pulumi.decodeInput(
        map['dicomStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
