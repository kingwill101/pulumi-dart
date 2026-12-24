// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_confidential_ledger_azuread_based_service_principal.dart';
import 'get_confidential_ledger_certificate_based_security_principal.dart';

/// Result data returned by getConfidentialLedger.
class const GetConfidentialLedgerResult({
  final List<GetConfidentialLedgerAzureadBasedServicePrincipal>?
  azureadBasedServicePrincipals,
  final List<GetConfidentialLedgerCertificateBasedSecurityPrincipal>?
  certificateBasedSecurityPrincipals,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Identity Service Endpoint for this Confidential Ledger.
  final String? identityServiceEndpoint,

  /// The Endpoint for this Confidential Ledger.
  final String? ledgerEndpoint,

  /// The type of Confidential Ledger.
  final String? ledgerType,

  /// The supported Azure location where the Confidential Ledger exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the Confidential Ledger.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadBasedServicePrincipals': ?switch (azureadBasedServicePrincipals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfidentialLedgerAzureadBasedServicePrincipal,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'certificateBasedSecurityPrincipals':
          ?switch (certificateBasedSecurityPrincipals) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetConfidentialLedgerCertificateBasedSecurityPrincipal,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'id': ?id,
      'identityServiceEndpoint': ?identityServiceEndpoint,
      'ledgerEndpoint': ?ledgerEndpoint,
      'ledgerType': ?ledgerType,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadBasedServicePrincipals: pulumi.decodeOptional(
        map['azureadBasedServicePrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfidentialLedgerAzureadBasedServicePrincipal.fromMap,
        ),
      ),
      certificateBasedSecurityPrincipals: pulumi.decodeOptional(
        map['certificateBasedSecurityPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfidentialLedgerCertificateBasedSecurityPrincipal.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityServiceEndpoint: pulumi.decodeOptional(
        map['identityServiceEndpoint'],
        pulumi.decodeString,
      ),
      ledgerEndpoint: pulumi.decodeOptional(
        map['ledgerEndpoint'],
        pulumi.decodeString,
      ),
      ledgerType: pulumi.decodeOptional(map['ledgerType'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
