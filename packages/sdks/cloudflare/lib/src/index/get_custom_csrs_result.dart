// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomCsrsResult({
  /// Account identifier associated with this CSR.
  required final pulumi.Input<String> accountTag,

  /// The common name (domain) for the CSR.
  required final pulumi.Input<String> commonName,

  /// Two-letter ISO 3166-1 alpha-2 country code.
  required final pulumi.Input<String> country,

  /// When the CSR was created.
  required final pulumi.Input<String> createdAt,

  /// The PEM-encoded Certificate Signing Request.
  required final pulumi.Input<String> csr,

  /// Optional description for the CSR.
  required final pulumi.Input<String> description,

  /// Custom CSR identifier tag.
  required final pulumi.Input<String> id,

  /// The key algorithm used to generate the CSR.
  /// Available values: "rsa2048", "p256v1".
  required final pulumi.Input<String> keyType,

  /// City or locality name.
  required final pulumi.Input<String> locality,

  /// Human-readable name for the CSR.
  required final pulumi.Input<String> name,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Organizational unit name.
  required final pulumi.Input<String> organizationalUnit,

  /// Subject Alternative Names included in the CSR.
  required final pulumi.Input<List<String>> sans,

  /// State or province name.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTag': accountTag,
      'commonName': commonName,
      'country': country,
      'createdAt': createdAt,
      'csr': csr,
      'description': description,
      'id': id,
      'keyType': keyType,
      'locality': locality,
      'name': name,
      'organization': organization,
      'organizationalUnit': organizationalUnit,
      'sans': sans,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTag: pulumi.decodeInput(map['accountTag'], pulumi.decodeString),
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      csr: pulumi.decodeInput(map['csr'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      locality: pulumi.decodeInput(map['locality'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      sans: pulumi.decodeInput(
        map['sans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
