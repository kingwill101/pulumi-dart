// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The public Account Merge Info model.
class const AccountMergeInfoResponse({
  /// The account location of the *other* account in the merge operation.
  required final pulumi.Input<String> accountLocation,

  /// The account name of the *other* account in the merge operation.
  required final pulumi.Input<String> accountName,

  /// The resource group name of the *other* account in the merge operation.
  required final pulumi.Input<String> accountResourceGroupName,

  /// The subscription id of the *other* account in the merge operation.
  required final pulumi.Input<String> accountSubscriptionId,

  /// The deprovisioned status of the account.
  /// Only applicable for the secondary account.
  required final pulumi.Input<bool> deprovisioned,

  /// The status of the merge operation.
  required final pulumi.Input<String> mergeStatus,

  /// The account's type for the merge operation.
  required final pulumi.Input<String> typeOfAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountLocation': accountLocation,
      'accountName': accountName,
      'accountResourceGroupName': accountResourceGroupName,
      'accountSubscriptionId': accountSubscriptionId,
      'deprovisioned': deprovisioned,
      'mergeStatus': mergeStatus,
      'typeOfAccount': typeOfAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountLocation: pulumi.decodeInput(
        map['accountLocation'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      accountResourceGroupName: pulumi.decodeInput(
        map['accountResourceGroupName'],
        pulumi.decodeString,
      ),
      accountSubscriptionId: pulumi.decodeInput(
        map['accountSubscriptionId'],
        pulumi.decodeString,
      ),
      deprovisioned: pulumi.decodeInput(
        map['deprovisioned'],
        pulumi.decodeBool,
      ),
      mergeStatus: pulumi.decodeInput(map['mergeStatus'], pulumi.decodeString),
      typeOfAccount: pulumi.decodeInput(
        map['typeOfAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
