// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_version_resource.dart';

/// Spec of the storage version migration.
class const StorageVersionMigrationSpecStoragemigrationK8sIoV1alpha1({
  /// The token used in the list options to get the next chunk of objects to migrate. When the .status.conditions indicates the migration is "Running", users can use this token to check the progress of the migration.
  final pulumi.Input<String?>? continueToken,

  /// The resource that is being migrated. The migrator sends requests to the endpoint serving the resource. Immutable.
  required final pulumi.Input<GroupVersionResource> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueToken': ?continueToken,
      'resource':
          pulumi.Input.mapInputValue<
            GroupVersionResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueToken: pulumi.decodeOptionalInput(
        map['continueToken'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        GroupVersionResource.fromMap,
      ),
    );
  }
}
