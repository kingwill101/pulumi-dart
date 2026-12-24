// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'protected_item_model_properties.dart';

/// {@template pulumi_datareplication_protected_item_args_doc}
/// The set of arguments for ProtectedItem.
/// {@endtemplate}
/// {@macro pulumi_datareplication_protected_item_args_doc}
class const ProtectedItemArgs({
  /// Protected item model properties.
  required final pulumi.Input<ProtectedItemModelProperties> properties,

  /// The protected item name.
  final pulumi.Input<String?>? protectedItemName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The vault name.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            ProtectedItemModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectedItemName': ?protectedItemName,
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ProtectedItemModelProperties.fromMap,
      ),
      protectedItemName: pulumi.decodeOptionalInput(
        map['protectedItemName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
