// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Azure FirstParty Managed Certificate provided by other first party resource providers to enable HTTPS.
class const AzureFirstPartyManagedCertificateParametersResponse({
  /// Certificate issuing authority.
  required final pulumi.Input<String> certificateAuthority,

  /// Certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// Resource reference to the Azure Key Vault certificate. Expected to be in format of /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.KeyVault/vaults/{vaultName}/secrets/{certificateName}
  required final pulumi.Input<ResourceReferenceResponse> secretSource,

  /// Subject name in the certificate.
  required final pulumi.Input<String> subject,

  /// The list of SANs.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// Certificate thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// The type of the secret resource.
  /// Expected value is 'AzureFirstPartyManagedCertificate'.
  required final pulumi.Input<String> type,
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
      'subject': subject,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'thumbprint': thumbprint,
      'type': type,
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
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
