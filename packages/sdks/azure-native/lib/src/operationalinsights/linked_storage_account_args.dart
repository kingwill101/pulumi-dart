// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_linked_storage_account_args_doc}
/// The set of arguments for LinkedStorageAccount.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_linked_storage_account_args_doc}
class const LinkedStorageAccountArgs({
  /// Linked storage accounts type.
  final pulumi.Input<String?>? dataSourceType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Linked storage accounts resources ids.
  final pulumi.Input<List<String>?>? storageAccountIds,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceType': ?dataSourceType,
      'resourceGroupName': resourceGroupName,
      'storageAccountIds': ?storageAccountIds,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceType: pulumi.decodeOptionalInput(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountIds: pulumi.decodeOptionalInput(
        map['storageAccountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
