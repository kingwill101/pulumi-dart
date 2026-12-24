// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_value_value_from_key_vault.dart';

/// {@template pulumi_apimanagement_named_value_named_value_args_doc}
/// The set of arguments for NamedValue.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_named_value_named_value_args_doc}
class const NamedValueArgs({
  /// The name of the API Management Service in which the API Management Named Value should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The display name of this API Management Named Value.
  required final pulumi.Input<String> displayName,

  /// The name of the API Management Named Value. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the API Management Named Value should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies whether the API Management Named Value is secret. Valid values are `true` or `false`. The default value is `false`.
  ///
  /// &gt; **NOTE:** setting the field `secret` to `true` doesn't make this field sensitive in the provider, instead it marks the value as secret and encrypts the value in Azure.
  final pulumi.Input<bool?>? secret,

  /// A list of tags to be applied to the API Management Named Value.
  final pulumi.Input<List<String>?>? tags,

  /// The value of this API Management Named Value.
  final pulumi.Input<String?>? value,

  /// A `valueFromKeyVault` block as defined below. If specified, `secret` must also be set to `true`.
  final pulumi.Input<NamedValueValueFromKeyVault?>? valueFromKeyVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'displayName': displayName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'secret': ?secret,
      'tags': ?tags,
      'value': ?value,
      'valueFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            NamedValueValueFromKeyVault,
            Map<String, dynamic>
          >(valueFromKeyVault, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['valueFromKeyVault'],
        NamedValueValueFromKeyVault.fromMap,
      ),
    );
  }
}
