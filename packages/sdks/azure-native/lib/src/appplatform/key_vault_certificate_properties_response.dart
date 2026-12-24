// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of certificate imported from key vault.
class KeyVaultCertificatePropertiesResponse {
  /// The activate date of certificate.
  final pulumi.Input<String> activateDate;

  /// Indicates whether to automatically synchronize certificate from key vault or not.
  final pulumi.Input<String?>? autoSync;

  /// The certificate version of key vault.
  final pulumi.Input<String?>? certVersion;

  /// The domain list of certificate.
  final pulumi.Input<List<String>> dnsNames;

  /// Optional. If set to true, it will not import private key from key vault.
  final pulumi.Input<bool?>? excludePrivateKey;

  /// The expiration date of certificate.
  final pulumi.Input<String> expirationDate;

  /// The issue date of certificate.
  final pulumi.Input<String> issuedDate;

  /// The issuer of certificate.
  final pulumi.Input<String> issuer;

  /// The certificate name of key vault.
  final pulumi.Input<String> keyVaultCertName;

  /// Provisioning state of the Certificate
  final pulumi.Input<String> provisioningState;

  /// The subject name of certificate.
  final pulumi.Input<String> subjectName;

  /// The thumbprint of certificate.
  final pulumi.Input<String> thumbprint;

  /// The type of the certificate source.
  /// Expected value is 'KeyVaultCertificate'.
  final pulumi.Input<String> type;

  /// The vault uri of user key vault.
  final pulumi.Input<String> vaultUri;

  /// Creates a new [KeyVaultCertificatePropertiesResponse].
  /// [activateDate] The activate date of certificate.
  /// [autoSync] Indicates whether to automatically synchronize certificate from key vault or not.
  /// [certVersion] The certificate version of key vault.
  /// [dnsNames] The domain list of certificate.
  /// [excludePrivateKey] Optional. If set to true, it will not import private key from key vault.
  /// [expirationDate] The expiration date of certificate.
  /// [issuedDate] The issue date of certificate.
  /// [issuer] The issuer of certificate.
  /// [keyVaultCertName] The certificate name of key vault.
  /// [provisioningState] Provisioning state of the Certificate
  /// [subjectName] The subject name of certificate.
  /// [thumbprint] The thumbprint of certificate.
  /// [type] The type of the certificate source.
  /// [vaultUri] The vault uri of user key vault.
  new({
    required this.activateDate,
    pulumi.Input<String?>? autoSync,
    this.certVersion,
    required this.dnsNames,
    pulumi.Input<bool?>? excludePrivateKey,
    required this.expirationDate,
    required this.issuedDate,
    required this.issuer,
    required this.keyVaultCertName,
    required this.provisioningState,
    required this.subjectName,
    required this.thumbprint,
    required this.type,
    required this.vaultUri,
  }) : autoSync = autoSync ?? pulumi.Input.fromValue('Disabled'),
       excludePrivateKey = excludePrivateKey ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activateDate': activateDate,
      'autoSync': ?autoSync,
      'certVersion': ?certVersion,
      'dnsNames': dnsNames,
      'excludePrivateKey': ?excludePrivateKey,
      'expirationDate': expirationDate,
      'issuedDate': issuedDate,
      'issuer': issuer,
      'keyVaultCertName': keyVaultCertName,
      'provisioningState': provisioningState,
      'subjectName': subjectName,
      'thumbprint': thumbprint,
      'type': type,
      'vaultUri': vaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activateDate: pulumi.decodeInput(
        map['activateDate'],
        pulumi.decodeString,
      ),
      autoSync: pulumi.decodeOptionalInput(
        map['autoSync'],
        pulumi.decodeString,
      ),
      certVersion: pulumi.decodeOptionalInput(
        map['certVersion'],
        pulumi.decodeString,
      ),
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludePrivateKey: pulumi.decodeOptionalInput(
        map['excludePrivateKey'],
        pulumi.decodeBool,
      ),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      issuedDate: pulumi.decodeInput(map['issuedDate'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      keyVaultCertName: pulumi.decodeInput(
        map['keyVaultCertName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeInput(map['subjectName'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vaultUri: pulumi.decodeInput(map['vaultUri'], pulumi.decodeString),
    );
  }
}
