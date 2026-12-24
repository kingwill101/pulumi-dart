// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessMtlsCertificatesResult({
  /// The hostnames of the applications that will use this certificate.
  required final pulumi.Input<List<String>> associatedHostnames,
  required final pulumi.Input<String> expiresOn,

  /// The MD5 fingerprint of the certificate.
  required final pulumi.Input<String> fingerprint,

  /// The ID of the application that will use this certificate.
  required final pulumi.Input<String> id,

  /// The name of the certificate.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedHostnames': associatedHostnames,
      'expiresOn': expiresOn,
      'fingerprint': fingerprint,
      'id': id,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedHostnames: pulumi.decodeInput(
        map['associatedHostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
