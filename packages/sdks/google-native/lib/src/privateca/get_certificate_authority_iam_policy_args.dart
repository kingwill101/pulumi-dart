// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privateca_v1beta1_get_certificate_authority_iam_policy_args_doc}
/// Arguments for getCertificateAuthorityIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_privateca_v1beta1_get_certificate_authority_iam_policy_args_doc}
class const GetCertificateAuthorityIamPolicyArgs({
  required final pulumi.Input<String> certificateAuthorityId,
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityId': certificateAuthorityId,
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityId: pulumi.decodeInput(
        map['certificateAuthorityId'],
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
