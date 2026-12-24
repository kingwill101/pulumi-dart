// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_authenticated_origin_pulls_hostname_certificate_authenticated_origin_pulls_hostname_certificate_args_doc}
/// The set of arguments for AuthenticatedOriginPullsHostnameCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_authenticated_origin_pulls_hostname_certificate_authenticated_origin_pulls_hostname_certificate_args_doc}
class const AuthenticatedOriginPullsHostnameCertificateArgs({
  /// The hostname certificate.
  required final pulumi.Input<String> certificate,

  /// The hostname certificate's private key.
  required final pulumi.Input<String> privateKey,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'privateKey': privateKey,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
