// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustAccessMtlsCertificate resources.
class const ZeroTrustAccessMtlsCertificateState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The hostnames of the applications that will use this certificate.
  final pulumi.Input<List<String>?>? associatedHostnames,

  /// The certificate content.
  final pulumi.Input<String?>? certificate,
  final pulumi.Input<String?>? expiresOn,

  /// The MD5 fingerprint of the certificate.
  final pulumi.Input<String?>? fingerprint,

  /// The name of the certificate.
  final pulumi.Input<String?>? name,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'associatedHostnames': ?associatedHostnames,
      'certificate': ?certificate,
      'expiresOn': ?expiresOn,
      'fingerprint': ?fingerprint,
      'name': ?name,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      associatedHostnames: pulumi.decodeOptionalInput(
        map['associatedHostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
