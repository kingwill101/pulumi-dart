// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_registry_scope_map_registry_scope_map_args_doc}
/// The set of arguments for RegistryScopeMap.
/// {@endtemplate}
/// {@macro pulumi_containerservice_registry_scope_map_registry_scope_map_args_doc}
class const RegistryScopeMapArgs({
  /// A list of actions to attach to the scope map (e.g. `repo/content/read`, `repo2/content/delete`).
  required final pulumi.Input<List<String>> actions,

  /// The name of the Container Registry. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerRegistryName,

  /// The description of the Container Registry.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the scope map. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Container Registry token. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'containerRegistryName': containerRegistryName,
      'description': ?description,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerRegistryName: pulumi.decodeInput(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
