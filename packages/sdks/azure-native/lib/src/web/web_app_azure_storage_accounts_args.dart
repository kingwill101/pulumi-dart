// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_storage_info_value.dart';

/// {@template pulumi_web_web_app_azure_storage_accounts_args_doc}
/// The set of arguments for WebAppAzureStorageAccounts.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_azure_storage_accounts_args_doc}
class const WebAppAzureStorageAccountsArgs({
  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Azure storage accounts.
  final pulumi.Input<Map<String, AzureStorageInfoValue>?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AzureStorageInfoValue>,
            Map<String, Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AzureStorageInfoValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectMap(value, AzureStorageInfoValue.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
