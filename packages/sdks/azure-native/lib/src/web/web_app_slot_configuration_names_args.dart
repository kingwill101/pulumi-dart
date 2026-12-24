// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_slot_configuration_names_args_doc}
/// The set of arguments for WebAppSlotConfigurationNames.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_slot_configuration_names_args_doc}
class const WebAppSlotConfigurationNamesArgs({
  /// List of application settings names.
  final pulumi.Input<List<String>?>? appSettingNames,

  /// List of external Azure storage account identifiers.
  final pulumi.Input<List<String>?>? azureStorageConfigNames,

  /// List of connection string names.
  final pulumi.Input<List<String>?>? connectionStringNames,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettingNames': ?appSettingNames,
      'azureStorageConfigNames': ?azureStorageConfigNames,
      'connectionStringNames': ?connectionStringNames,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettingNames: pulumi.decodeOptionalInput(
        map['appSettingNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureStorageConfigNames: pulumi.decodeOptionalInput(
        map['azureStorageConfigNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionStringNames: pulumi.decodeOptionalInput(
        map['connectionStringNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
