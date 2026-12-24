// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  final String? accountName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the NetApp Snapshot exists.
  final String? location,
  final String? name,
  final String? poolName,
  final String? resourceGroupName,
  final String? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'poolName': ?poolName,
      'resourceGroupName': ?resourceGroupName,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      poolName: pulumi.decodeOptional(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeOptional(map['volumeName'], pulumi.decodeString),
    );
  }
}
