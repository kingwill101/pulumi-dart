// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Workload SQL Auto Protection intent item.
class const AzureWorkloadSQLAutoProtectionIntentResponse({
  /// Type of backup management for the backed up item.
  final pulumi.Input<String?>? backupManagementType,

  /// ID of the item which is getting protected, In case of Azure Vm , it is ProtectedItemId
  final pulumi.Input<String?>? itemId,

  /// ID of the backup policy with which this item is backed up.
  final pulumi.Input<String?>? policyId,

  /// backup protectionIntent type.
  /// Expected value is 'AzureWorkloadSQLAutoProtectionIntent'.
  required final pulumi.Input<String> protectionIntentItemType,

  /// Backup state of this backup item.
  final pulumi.Input<String?>? protectionState,

  /// ARM ID of the resource to be backed up.
  final pulumi.Input<String?>? sourceResourceId,

  /// Workload item type of the item for which intent is to be set
  final pulumi.Input<String?>? workloadItemType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'itemId': ?itemId,
      'policyId': ?policyId,
      'protectionIntentItemType': protectionIntentItemType,
      'protectionState': ?protectionState,
      'sourceResourceId': ?sourceResourceId,
      'workloadItemType': ?workloadItemType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      itemId: pulumi.decodeOptionalInput(map['itemId'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      protectionIntentItemType: pulumi.decodeInput(
        map['protectionIntentItemType'],
        pulumi.decodeString,
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      workloadItemType: pulumi.decodeOptionalInput(
        map['workloadItemType'],
        pulumi.decodeString,
      ),
    );
  }
}
