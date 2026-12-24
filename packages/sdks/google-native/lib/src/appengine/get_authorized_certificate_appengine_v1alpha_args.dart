// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1alpha_get_authorized_certificate_appengine_v1alpha_args_doc}
/// Arguments for getAuthorizedCertificate.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1alpha_get_authorized_certificate_appengine_v1alpha_args_doc}
class const GetAuthorizedCertificateAppengineV1alphaArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> authorizedCertificateId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'authorizedCertificateId': authorizedCertificateId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      authorizedCertificateId: pulumi.decodeInput(
        map['authorizedCertificateId'],
        pulumi.decodeString,
      ),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
