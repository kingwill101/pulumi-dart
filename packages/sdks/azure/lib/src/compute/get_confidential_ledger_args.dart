// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_confidential_ledger_get_confidential_ledger_args_doc}
/// Arguments for getConfidentialLedger.
/// {@endtemplate}
/// {@macro pulumi_compute_get_confidential_ledger_get_confidential_ledger_args_doc}
class const GetConfidentialLedgerArgs({
  /// Specifies the name of this Confidential Ledger.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Resource Group where this Confidential Ledger exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
