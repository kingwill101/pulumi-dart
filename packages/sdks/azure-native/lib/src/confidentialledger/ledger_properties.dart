// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadbased_security_principal.dart';
import 'cert_based_security_principal.dart';

/// Additional Confidential Ledger properties.
class const LedgerProperties({
  /// Array of all AAD based Security Principals.
  final pulumi.Input<List<AADBasedSecurityPrincipal>?>?
  aadBasedSecurityPrincipals,

  /// Array of all cert based Security Principals.
  final pulumi.Input<List<CertBasedSecurityPrincipal>?>?
  certBasedSecurityPrincipals,

  /// SKU associated with the ledger
  final pulumi.Input<dynamic>? ledgerSku,

  /// Type of Confidential Ledger
  final pulumi.Input<dynamic>? ledgerType,

  /// Object representing RunningState for Ledger.
  final pulumi.Input<dynamic>? runningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadBasedSecurityPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AADBasedSecurityPrincipal>,
            List<Map<String, dynamic>>
          >(
            aadBasedSecurityPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  AADBasedSecurityPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certBasedSecurityPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertBasedSecurityPrincipal>,
            List<Map<String, dynamic>>
          >(
            certBasedSecurityPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  CertBasedSecurityPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ledgerSku': ?ledgerSku,
      'ledgerType': ?ledgerType,
      'runningState': ?runningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadBasedSecurityPrincipals: pulumi.decodeOptionalInput(
        map['aadBasedSecurityPrincipals'],
        (value) =>
            pulumi.decodeObjectList(value, AADBasedSecurityPrincipal.fromMap),
      ),
      certBasedSecurityPrincipals: pulumi.decodeOptionalInput(
        map['certBasedSecurityPrincipals'],
        (value) =>
            pulumi.decodeObjectList(value, CertBasedSecurityPrincipal.fromMap),
      ),
      ledgerSku: pulumi.decodeOptionalInput(map['ledgerSku'], (value) => value),
      ledgerType: pulumi.decodeOptionalInput(
        map['ledgerType'],
        (value) => value,
      ),
      runningState: pulumi.decodeOptionalInput(
        map['runningState'],
        (value) => value,
      ),
    );
  }
}
