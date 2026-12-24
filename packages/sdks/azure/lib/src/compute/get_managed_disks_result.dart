// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_disks_disk.dart';

/// Result data returned by getManagedDisks.
class const GetManagedDisksResult({
  /// a `disk` block as detailed below.
  final List<GetManagedDisksDisk>? disks,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetManagedDisksDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, GetManagedDisksDisk.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
