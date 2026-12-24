// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vault_model_properties.dart';

/// {@template pulumi_datareplication_vault_args_doc}
/// The set of arguments for Vault.
/// {@endtemplate}
/// {@macro pulumi_datareplication_vault_args_doc}
class const VaultArgs({
  /// Gets or sets the location of the vault.
  final pulumi.Input<String?>? location,

  /// Vault properties.
  final pulumi.Input<VaultModelProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The vault name.
  final pulumi.Input<String?>? vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VaultModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': ?vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VaultModelProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeOptionalInput(
        map['vaultName'],
        pulumi.decodeString,
      ),
    );
  }
}
