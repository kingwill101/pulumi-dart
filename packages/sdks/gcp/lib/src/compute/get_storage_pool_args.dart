// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_storage_pool_get_storage_pool_args_doc}
/// Arguments for getStoragePool.
/// {@endtemplate}
/// {@macro pulumi_compute_get_storage_pool_get_storage_pool_args_doc}
class const GetStoragePoolArgs({
  /// The name of the Storage Pool.
  required final pulumi.Input<String> name,

  /// The project in which the Storage Pool exists. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The zone where the Storage Pool resides.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'project': ?project, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
