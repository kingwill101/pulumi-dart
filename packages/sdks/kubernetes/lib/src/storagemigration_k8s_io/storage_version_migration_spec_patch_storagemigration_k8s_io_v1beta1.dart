// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/group_resource_patch.dart';

/// Spec of the storage version migration.
class const StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1({
  /// The resource that is being migrated. The migrator sends requests to the endpoint serving the resource. Immutable.
  final pulumi.Input<GroupResourcePatch?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            GroupResourcePatch,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        GroupResourcePatch.fromMap,
      ),
    );
  }
}
