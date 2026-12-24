// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AAD based security principal with associated Ledger RoleName
class const AADBasedSecurityPrincipalResponse({
  /// LedgerRole associated with the Security Principal of Ledger
  final pulumi.Input<String?>? ledgerRoleName,

  /// UUID/GUID based Principal Id of the Security Principal
  final pulumi.Input<String?>? principalId,

  /// UUID/GUID based Tenant Id of the Security Principal
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ledgerRoleName': ?ledgerRoleName,
      'principalId': ?principalId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ledgerRoleName: pulumi.decodeOptionalInput(
        map['ledgerRoleName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
