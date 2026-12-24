// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_signing_request_condition_patch_certificates_k8s_io_v1beta1.dart';

class const CertificateSigningRequestStatusPatchCertificatesK8sIoV1beta1({
  /// If request was approved, the controller will place the issued certificate here.
  final pulumi.Input<String?>? certificate,

  /// Conditions applied to the request, such as approval or denial.
  final pulumi.Input<
    List<CertificateSigningRequestConditionPatchCertificatesK8sIoV1beta1>?
  >?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateSigningRequestConditionPatchCertificatesK8sIoV1beta1
            >,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateSigningRequestConditionPatchCertificatesK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateSigningRequestConditionPatchCertificatesK8sIoV1beta1
              .fromMap,
        ),
      ),
    );
  }
}
