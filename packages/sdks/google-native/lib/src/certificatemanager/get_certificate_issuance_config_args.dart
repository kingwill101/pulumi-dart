// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_certificatemanager_v1_get_certificate_issuance_config_args_doc}
/// Arguments for getCertificateIssuanceConfig.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_get_certificate_issuance_config_args_doc}
class const GetCertificateIssuanceConfigArgs({
  required final pulumi.Input<String> certificateIssuanceConfigId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateIssuanceConfigId': certificateIssuanceConfigId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateIssuanceConfigId: pulumi.decodeInput(
        map['certificateIssuanceConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
