// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHciStoragePath.
class const GetHciStoragePathResult({
  /// The ID of the Custom Location where the Stack HCI Storage Path exists.
  final String? customLocationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Stack HCI Storage Path exists.
  final String? location,
  final String? name,

  /// The file path on the disk where the Stack HCI Storage Path was created.
  final String? path,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Stack HCI Storage Path.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLocationId': ?customLocationId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'path': ?path,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocationId: pulumi.decodeOptional(
        map['customLocationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
