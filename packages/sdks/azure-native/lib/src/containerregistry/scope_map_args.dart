// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_scope_map_args_doc}
/// The set of arguments for ScopeMap.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_scope_map_args_doc}
class const ScopeMapArgs({
  /// The list of scoped permissions for registry artifacts.
  /// E.g. repositories/repository-name/content/read,
  /// repositories/repository-name/metadata/write
  required final pulumi.Input<List<String>> actions,

  /// The user friendly description of the scope map.
  final pulumi.Input<String?>? description,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the scope map.
  final pulumi.Input<String?>? scopeMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'description': ?description,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'scopeMapName': ?scopeMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeMapName: pulumi.decodeOptionalInput(
        map['scopeMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
