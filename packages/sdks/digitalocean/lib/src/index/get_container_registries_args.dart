// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_container_registries_get_container_registries_args_doc}
/// Arguments for getContainerRegistries.
/// {@endtemplate}
/// {@macro pulumi_index_get_container_registries_get_container_registries_args_doc}
class const GetContainerRegistriesArgs({
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
