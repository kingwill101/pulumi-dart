// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_named_value_value_from_key_vault.dart';

/// {@template pulumi_apimanagement_workspace_named_value_workspace_named_value_args_doc}
/// The set of arguments for WorkspaceNamedValue.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_named_value_workspace_named_value_args_doc}
class const WorkspaceNamedValueArgs({
  /// The ID of the API Management Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementWorkspaceId,

  /// The display name of this API Management Workspace Named Value.
  required final pulumi.Input<String> displayName,

  /// The name of the API Management Workspace Named Value. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies whether the API Management Workspace Named Value is secret. Defaults to `false`.
  ///
  /// &gt; **Note:** Setting the field `secret` to `true` does not make this field sensitive in Terraform, instead it marks the value as secret and encrypts the value in Azure.
  final pulumi.Input<bool?>? secret,

  /// A list of tags to be applied to the API Management Workspace Named Value.
  final pulumi.Input<List<String>?>? tags,

  /// The value of this API Management Workspace Named Value.
  ///
  /// &gt; **Note:** Exactly one of `value` or `valueFromKeyVault` must be specified.
  final pulumi.Input<String?>? value,

  /// A `valueFromKeyVault` block as defined below.
  ///
  /// &gt; **Note:** Exactly one of `value` or `valueFromKeyVault` must be specified. If `valueFromKeyVault` is specified, `secret` must also be set to `true`.
  final pulumi.Input<WorkspaceNamedValueValueFromKeyVault?>? valueFromKeyVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': apiManagementWorkspaceId,
      'displayName': displayName,
      'name': ?name,
      'secret': ?secret,
      'tags': ?tags,
      'value': ?value,
      'valueFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceNamedValueValueFromKeyVault,
            Map<String, dynamic>
          >(valueFromKeyVault, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['valueFromKeyVault'],
        WorkspaceNamedValueValueFromKeyVault.fromMap,
      ),
    );
  }
}
