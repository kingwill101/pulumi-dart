// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LedgerCertificateBasedSecurityPrincipal({
  /// Specifies the Ledger Role to grant this Certificate Security Principal. Possible values are `Administrator`, `Contributor` and `Reader`.
  required final pulumi.Input<String> ledgerRoleName,

  /// The public key, in PEM format, of the certificate used by this identity to authenticate with the Confidential Ledger.
  required final pulumi.Input<String> pemPublicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ledgerRoleName': ledgerRoleName,
      'pemPublicKey': pemPublicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ledgerRoleName: pulumi.decodeInput(
        map['ledgerRoleName'],
        pulumi.decodeString,
      ),
      pemPublicKey: pulumi.decodeInput(
        map['pemPublicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
