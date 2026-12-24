// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_container_registry_get_container_registry_args_doc}
/// Arguments for getContainerRegistry.
/// {@endtemplate}
/// {@macro pulumi_index_get_container_registry_get_container_registry_args_doc}
class const GetContainerRegistryArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
