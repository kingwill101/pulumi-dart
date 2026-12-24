// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_component_linked_storage_account_args_doc}
/// Arguments for getComponentLinkedStorageAccount.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_component_linked_storage_account_args_doc}
class const GetComponentLinkedStorageAccountArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,

  /// The type of the Application Insights component data source for the linked storage account.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
