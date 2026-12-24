// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_issuer_admin.dart';

/// Result data returned by getCertificateIssuer.
class const GetCertificateIssuerResult({
  /// The account number with the third-party Certificate Issuer.
  final String? accountId,

  /// A list of `admin` blocks as defined below.
  final List<GetCertificateIssuerAdmin>? admins,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultId,
  final String? name,

  /// The organization ID with the third-party Certificate Issuer.
  final String? orgId,

  /// The name of the third-party Certificate Issuer.
  final String? providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'admins': ?switch (admins) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateIssuerAdmin,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'keyVaultId': ?keyVaultId,
      'name': ?name,
      'orgId': ?orgId,
      'providerName': ?providerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      admins: pulumi.decodeOptional(
        map['admins'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificateIssuerAdmin.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
