// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_scope_map_args_doc}
/// Arguments for getScopeMap.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_scope_map_args_doc}
class const GetScopeMapArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the scope map.
  required final pulumi.Input<String> scopeMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'scopeMapName': scopeMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeMapName: pulumi.decodeInput(
        map['scopeMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
