// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_v1beta1_get_dataset_dicom_store_iam_policy_healthcare_v1beta1_args_doc}
/// Arguments for getDatasetDicomStoreIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_get_dataset_dicom_store_iam_policy_healthcare_v1beta1_args_doc}
class const GetDatasetDicomStoreIamPolicyHealthcareV1beta1Args({
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> dicomStoreId,
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'dicomStoreId': dicomStoreId,
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      dicomStoreId: pulumi.decodeInput(
        map['dicomStoreId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
