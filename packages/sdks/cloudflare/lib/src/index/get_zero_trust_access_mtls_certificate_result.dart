// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessMtlsCertificate.
class const GetZeroTrustAccessMtlsCertificateResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The hostnames of the applications that will use this certificate.
  final List<String>? associatedHostnames,

  /// UUID.
  final String? certificateId,
  final String? expiresOn,

  /// The MD5 fingerprint of the certificate.
  final String? fingerprint,

  /// UUID.
  final String? id,

  /// The name of the certificate.
  final String? name,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'associatedHostnames': ?associatedHostnames,
      'certificateId': ?certificateId,
      'expiresOn': ?expiresOn,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'name': ?name,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      associatedHostnames: pulumi.decodeOptional(
        map['associatedHostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
