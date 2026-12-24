// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information required to contact CA service.
class const CertificateAuthorityServiceConfigResponse({
  /// A CA pool resource used to issue a certificate. The CA pool string has a relative resource path following the form "projects/{project}/locations/{location}/caPools/{ca_pool}".
  required final pulumi.Input<String> caPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caPool': caPool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(caPool: pulumi.decodeInput(map['caPool'], pulumi.decodeString));
  }
}
