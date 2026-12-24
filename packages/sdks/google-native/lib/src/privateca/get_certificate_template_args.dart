// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privateca_v1_get_certificate_template_args_doc}
/// Arguments for getCertificateTemplate.
/// {@endtemplate}
/// {@macro pulumi_privateca_v1_get_certificate_template_args_doc}
class const GetCertificateTemplateArgs({
  required final pulumi.Input<String> certificateTemplateId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTemplateId': certificateTemplateId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTemplateId: pulumi.decodeInput(
        map['certificateTemplateId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
