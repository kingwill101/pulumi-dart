// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cert based security principal with Ledger RoleName
class const CertBasedSecurityPrincipalResponse({
  /// Public key of the user cert (.pem or .cer)
  final pulumi.Input<String?>? cert,

  /// LedgerRole associated with the Security Principal of Ledger
  final pulumi.Input<String?>? ledgerRoleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cert': ?cert, 'ledgerRoleName': ?ledgerRoleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      ledgerRoleName: pulumi.decodeOptionalInput(
        map['ledgerRoleName'],
        pulumi.decodeString,
      ),
    );
  }
}
