// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_registry_scope_map_get_registry_scope_map_args_doc}
/// Arguments for getRegistryScopeMap.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_registry_scope_map_get_registry_scope_map_args_doc}
class const GetRegistryScopeMapArgs({
  /// The Name of the Container Registry where the token exists.
  required final pulumi.Input<String> containerRegistryName,

  /// The name of the Container Registry token.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where this Container Registry token exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryName': containerRegistryName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryName: pulumi.decodeInput(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
