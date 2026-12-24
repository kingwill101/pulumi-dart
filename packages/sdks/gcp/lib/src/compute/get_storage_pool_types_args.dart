// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_storage_pool_types_get_storage_pool_types_args_doc}
/// Arguments for getStoragePoolTypes.
/// {@endtemplate}
/// {@macro pulumi_compute_get_storage_pool_types_get_storage_pool_types_args_doc}
class const GetStoragePoolTypesArgs({
  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Name of the storage pool type.
  ///
  ///
  /// - - -
  required final pulumi.Input<String> storagePoolType,

  /// The name of the zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'storagePoolType': storagePoolType,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storagePoolType: pulumi.decodeInput(
        map['storagePoolType'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
