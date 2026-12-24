// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_authenticated_origin_pulls_hostname_certificate_get_authenticated_origin_pulls_hostname_certificate_args_doc}
/// Arguments for getAuthenticatedOriginPullsHostnameCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_authenticated_origin_pulls_hostname_certificate_get_authenticated_origin_pulls_hostname_certificate_args_doc}
class const GetAuthenticatedOriginPullsHostnameCertificateArgs({
  /// Identifier.
  required final pulumi.Input<String> certificateId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateId': certificateId, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
