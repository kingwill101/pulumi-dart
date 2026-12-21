// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'secret_properties.dart';

/// {@template pulumi_keyvault_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_keyvault_secret_args_doc}
class SecretArgs {
  /// Properties of the secret
  final pulumi.Input<SecretProperties> properties;
  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;
  /// The name of the secret.
  final pulumi.Input<String?>? secretName;
  /// The tags that will be assigned to the secret.
  final pulumi.Input<Map<String, String>?>? tags;
  /// The name of the vault.
  final pulumi.Input<String> vaultName;

  /// Creates a new [SecretArgs].
  /// [properties] Properties of the secret
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [secretName] The name of the secret.
  /// [tags] The tags that will be assigned to the secret.
  /// [vaultName] The name of the vault.
  const SecretArgs({
    required this.properties,
    required this.resourceGroupName,
    this.secretName,
    this.tags,
    required this.vaultName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': pulumi.Input.mapInputValue<SecretProperties, Map<String, dynamic>>(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'secretName': ?secretName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory SecretArgs.fromMap(Map<String, dynamic> map) {
    return SecretArgs(
      properties: pulumi.Input.fromValue(SecretProperties.fromMap((map['properties']! as Map).cast<String, dynamic>())),
      resourceGroupName: pulumi.Input.fromValue(map['resourceGroupName'] as String),
      secretName: (() { final guardedValue = map['secretName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      vaultName: pulumi.Input.fromValue(map['vaultName'] as String),
    );
  }
}
