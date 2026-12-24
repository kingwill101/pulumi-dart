// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IaaS VM specific backup protection intent item.
class const AzureResourceProtectionIntentResponse({
  /// Type of backup management for the backed up item.
  final pulumi.Input<String?>? backupManagementType,

  /// Friendly name of the VM represented by this backup item.
  final pulumi.Input<String?>? friendlyName,

  /// ID of the item which is getting protected, In case of Azure Vm , it is ProtectedItemId
  final pulumi.Input<String?>? itemId,

  /// ID of the backup policy with which this item is backed up.
  final pulumi.Input<String?>? policyId,

  /// backup protectionIntent type.
  /// Expected value is 'AzureResourceItem'.
  required final pulumi.Input<String> protectionIntentItemType,

  /// Backup state of this backup item.
  final pulumi.Input<String?>? protectionState,

  /// ARM ID of the resource to be backed up.
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'friendlyName': ?friendlyName,
      'itemId': ?itemId,
      'policyId': ?policyId,
      'protectionIntentItemType': protectionIntentItemType,
      'protectionState': ?protectionState,
      'sourceResourceId': ?sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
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
    );
  }
}
