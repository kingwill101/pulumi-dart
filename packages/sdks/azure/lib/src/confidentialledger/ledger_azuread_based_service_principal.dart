// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LedgerAzureadBasedServicePrincipal({
  /// Specifies the Ledger Role to grant this AzureAD Service Principal. Possible values are `Administrator`, `Contributor` and `Reader`.
  required final pulumi.Input<String> ledgerRoleName,

  /// Specifies the Principal ID of the AzureAD Service Principal.
  required final pulumi.Input<String> principalId,

  /// Specifies the Tenant ID for this AzureAD Service Principal.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ledgerRoleName': ledgerRoleName,
      'principalId': principalId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ledgerRoleName: pulumi.decodeInput(
        map['ledgerRoleName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
