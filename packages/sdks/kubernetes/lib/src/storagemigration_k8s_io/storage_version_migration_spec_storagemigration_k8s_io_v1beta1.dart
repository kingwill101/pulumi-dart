// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/group_resource.dart';

/// Spec of the storage version migration.
class const StorageVersionMigrationSpecStoragemigrationK8sIoV1beta1({
  /// The resource that is being migrated. The migrator sends requests to the endpoint serving the resource. Immutable.
  required final pulumi.Input<GroupResource> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          pulumi.Input.mapInputValue<GroupResource, Map<String, dynamic>>(
            resource,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeObjectInput(
        map['resource'],
        GroupResource.fromMap,
      ),
    );
  }
}
