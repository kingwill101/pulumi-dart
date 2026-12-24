// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Customer Certificate used for https
class const CustomerCertificateParametersResponse({
  /// Certificate issuing authority.
  required final pulumi.Input<String> certificateAuthority,

  /// Certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// Resource reference to the Azure Key Vault certificate. Expected to be in format of /subscriptions/{​​​​​​​​​subscriptionId}​​​​​​​​​/resourceGroups/{​​​​​​​​​resourceGroupName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/providers/Microsoft.KeyVault/vaults/{vaultName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​/secrets/{certificateName}​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​​
  required final pulumi.Input<ResourceReferenceResponse> secretSource,

  /// Version of the secret to be used
  final pulumi.Input<String?>? secretVersion,

  /// Subject name in the certificate.
  required final pulumi.Input<String> subject,

  /// The list of SANs.
  required final pulumi.Input<List<String>> subjectAlternativeNames,

  /// Certificate thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// The type of the secret resource.
  /// Expected value is 'CustomerCertificate'.
  required final pulumi.Input<String> type,

  /// Whether to use the latest version for the certificate
  final pulumi.Input<bool?>? useLatestVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': certificateAuthority,
      'expirationDate': expirationDate,
      'secretSource':
          pulumi.Input.mapInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(secretSource, (value) => value.toMap()),
      'secretVersion': ?secretVersion,
      'subject': subject,
      'subjectAlternativeNames': subjectAlternativeNames,
      'thumbprint': thumbprint,
      'type': type,
      'useLatestVersion': ?useLatestVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      secretSource: pulumi.decodeObjectInput(
        map['secretSource'],
        ResourceReferenceResponse.fromMap,
      ),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useLatestVersion: pulumi.decodeOptionalInput(
        map['useLatestVersion'],
        pulumi.decodeBool,
      ),
    );
  }
}
