// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomCsr.
class const GetCustomCsrResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// Account identifier associated with this CSR.
  final String? accountTag,

  /// The common name (domain) for the CSR.
  final String? commonName,

  /// Two-letter ISO 3166-1 alpha-2 country code.
  final String? country,

  /// When the CSR was created.
  final String? createdAt,

  /// The PEM-encoded Certificate Signing Request.
  final String? csr,

  /// Custom CSR identifier tag.
  final String? customCsrId,

  /// Optional description for the CSR.
  final String? description,
  final Map<String, dynamic>? filter,

  /// Custom CSR identifier tag.
  final String? id,

  /// The key algorithm used to generate the CSR.
  /// Available values: "rsa2048", "p256v1".
  final String? keyType,

  /// City or locality name.
  final String? locality,

  /// Human-readable name for the CSR.
  final String? name,

  /// Organization name.
  final String? organization,

  /// Organizational unit name.
  final String? organizationalUnit,

  /// Subject Alternative Names included in the CSR.
  final List<String>? sans,

  /// State or province name.
  final String? state,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'commonName': ?commonName,
      'country': ?country,
      'createdAt': ?createdAt,
      'csr': ?csr,
      'customCsrId': ?customCsrId,
      'description': ?description,
      'filter': ?filter,
      'id': ?id,
      'keyType': ?keyType,
      'locality': ?locality,
      'name': ?name,
      'organization': ?organization,
      'organizationalUnit': ?organizationalUnit,
      'sans': ?sans,
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountTag: pulumi.decodeOptional(map['accountTag'], pulumi.decodeString),
      commonName: pulumi.decodeOptional(map['commonName'], pulumi.decodeString),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      csr: pulumi.decodeOptional(map['csr'], pulumi.decodeString),
      customCsrId: pulumi.decodeOptional(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptional(
        map['filter'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyType: pulumi.decodeOptional(map['keyType'], pulumi.decodeString),
      locality: pulumi.decodeOptional(map['locality'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptional(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      sans: pulumi.decodeOptional(
        map['sans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
