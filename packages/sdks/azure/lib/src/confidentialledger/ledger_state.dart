// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ledger_azuread_based_service_principal.dart';
import 'ledger_certificate_based_security_principal.dart';

/// Input properties used for looking up and filtering Ledger resources.
class const LedgerState({
  /// A list of `azureadBasedServicePrincipal` blocks as defined below.
  final pulumi.Input<List<LedgerAzureadBasedServicePrincipal>?>?
  azureadBasedServicePrincipals,

  /// A list of `certificateBasedSecurityPrincipal` blocks as defined below.
  final pulumi.Input<List<LedgerCertificateBasedSecurityPrincipal>?>?
  certificateBasedSecurityPrincipals,

  /// The Identity Service Endpoint for this Confidential Ledger.
  final pulumi.Input<String?>? identityServiceEndpoint,

  /// The Endpoint for this Confidential Ledger.
  final pulumi.Input<String?>? ledgerEndpoint,

  /// Specifies the type of Confidential Ledger. Possible values are `Private` and `Public`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? ledgerType,

  /// Specifies the supported Azure location where the Confidential Ledger exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Confidential Ledger. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Confidential Ledger exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the Confidential Ledger.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadBasedServicePrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<LedgerAzureadBasedServicePrincipal>,
            List<Map<String, dynamic>>
          >(
            azureadBasedServicePrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  LedgerAzureadBasedServicePrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateBasedSecurityPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<LedgerCertificateBasedSecurityPrincipal>,
            List<Map<String, dynamic>>
          >(
            certificateBasedSecurityPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  LedgerCertificateBasedSecurityPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      azureadBasedServicePrincipals: pulumi.decodeOptionalInput(
        map['azureadBasedServicePrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          LedgerAzureadBasedServicePrincipal.fromMap,
        ),
      ),
      certificateBasedSecurityPrincipals: pulumi.decodeOptionalInput(
        map['certificateBasedSecurityPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          LedgerCertificateBasedSecurityPrincipal.fromMap,
        ),
      ),
      identityServiceEndpoint: pulumi.decodeOptionalInput(
        map['identityServiceEndpoint'],
        pulumi.decodeString,
      ),
      ledgerEndpoint: pulumi.decodeOptionalInput(
        map['ledgerEndpoint'],
        pulumi.decodeString,
      ),
      ledgerType: pulumi.decodeOptionalInput(
        map['ledgerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
