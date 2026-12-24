// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadbased_security_principal_response.dart';
import 'cert_based_security_principal_response.dart';

/// Additional Confidential Ledger properties.
class const LedgerPropertiesResponse({
  /// Array of all AAD based Security Principals.
  final pulumi.Input<List<AADBasedSecurityPrincipalResponse>?>?
  aadBasedSecurityPrincipals,

  /// Array of all cert based Security Principals.
  final pulumi.Input<List<CertBasedSecurityPrincipalResponse>?>?
  certBasedSecurityPrincipals,

  /// Endpoint for accessing network identity.
  required final pulumi.Input<String> identityServiceUri,

  /// Internal namespace for the Ledger
  required final pulumi.Input<String> ledgerInternalNamespace,

  /// Unique name for the Confidential Ledger.
  required final pulumi.Input<String> ledgerName,

  /// SKU associated with the ledger
  final pulumi.Input<String?>? ledgerSku,

  /// Type of Confidential Ledger
  final pulumi.Input<String?>? ledgerType,

  /// Endpoint for calling Ledger Service.
  required final pulumi.Input<String> ledgerUri,

  /// Provisioning state of Ledger Resource
  required final pulumi.Input<String> provisioningState,

  /// Object representing RunningState for Ledger.
  final pulumi.Input<String?>? runningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadBasedSecurityPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AADBasedSecurityPrincipalResponse>,
            List<Map<String, dynamic>>
          >(
            aadBasedSecurityPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  AADBasedSecurityPrincipalResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certBasedSecurityPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertBasedSecurityPrincipalResponse>,
            List<Map<String, dynamic>>
          >(
            certBasedSecurityPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  CertBasedSecurityPrincipalResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identityServiceUri': identityServiceUri,
      'ledgerInternalNamespace': ledgerInternalNamespace,
      'ledgerName': ledgerName,
      'ledgerSku': ?ledgerSku,
      'ledgerType': ?ledgerType,
      'ledgerUri': ledgerUri,
      'provisioningState': provisioningState,
      'runningState': ?runningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadBasedSecurityPrincipals: pulumi.decodeOptionalInput(
        map['aadBasedSecurityPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          AADBasedSecurityPrincipalResponse.fromMap,
        ),
      ),
      certBasedSecurityPrincipals: pulumi.decodeOptionalInput(
        map['certBasedSecurityPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          CertBasedSecurityPrincipalResponse.fromMap,
        ),
      ),
      identityServiceUri: pulumi.decodeInput(
        map['identityServiceUri'],
        pulumi.decodeString,
      ),
      ledgerInternalNamespace: pulumi.decodeInput(
        map['ledgerInternalNamespace'],
        pulumi.decodeString,
      ),
      ledgerName: pulumi.decodeInput(map['ledgerName'], pulumi.decodeString),
      ledgerSku: pulumi.decodeOptionalInput(
        map['ledgerSku'],
        pulumi.decodeString,
      ),
      ledgerType: pulumi.decodeOptionalInput(
        map['ledgerType'],
        pulumi.decodeString,
      ),
      ledgerUri: pulumi.decodeInput(map['ledgerUri'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runningState: pulumi.decodeOptionalInput(
        map['runningState'],
        pulumi.decodeString,
      ),
    );
  }
}
