// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_v1beta1_get_fhir_healthcare_v1beta1_args_doc}
/// Arguments for getFhir.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_get_fhir_healthcare_v1beta1_args_doc}
class const GetFhirHealthcareV1beta1Args({
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> fhirId,
  required final pulumi.Input<String> fhirId1,
  required final pulumi.Input<String> fhirStoreId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'fhirId': fhirId,
      'fhirId1': fhirId1,
      'fhirStoreId': fhirStoreId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      fhirId: pulumi.decodeInput(map['fhirId'], pulumi.decodeString),
      fhirId1: pulumi.decodeInput(map['fhirId1'], pulumi.decodeString),
      fhirStoreId: pulumi.decodeInput(map['fhirStoreId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
