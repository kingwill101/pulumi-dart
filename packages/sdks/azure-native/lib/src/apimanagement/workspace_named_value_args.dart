// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_contract_create_properties.dart';

/// {@template pulumi_apimanagement_workspace_named_value_args_doc}
/// The set of arguments for WorkspaceNamedValue.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_named_value_args_doc}
class const WorkspaceNamedValueArgs({
  /// Unique name of NamedValue. It may contain only letters, digits, period, dash, and underscore characters.
  required final pulumi.Input<String> displayName,

  /// KeyVault location details of the namedValue.
  final pulumi.Input<KeyVaultContractCreateProperties?>? keyVault,

  /// Identifier of the NamedValue.
  final pulumi.Input<String?>? namedValueId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Determines whether the value is a secret and should be encrypted or not. Default value is false.
  final pulumi.Input<bool?>? secret,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Optional tags that when provided can be used to filter the NamedValue list.
  final pulumi.Input<List<String>?>? tags,

  /// Value of the NamedValue. Can contain policy expressions. It may not be empty or consist only of whitespace. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final pulumi.Input<String?>? value,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultContractCreateProperties,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'namedValueId': ?namedValueId,
      'resourceGroupName': resourceGroupName,
      'secret': ?secret,
      'serviceName': serviceName,
      'tags': ?tags,
      'value': ?value,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KeyVaultContractCreateProperties.fromMap,
      ),
      namedValueId: pulumi.decodeOptionalInput(
        map['namedValueId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
