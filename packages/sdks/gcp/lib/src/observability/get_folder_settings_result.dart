// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFolderSettings.
class const GetFolderSettingsResult({
  final String? defaultStorageLocation,
  final String? folder,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,
  final String? location,
  final String? name,
  final String? serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocation': ?defaultStorageLocation,
      'folder': ?folder,
      'id': ?id,
      'kmsKeyName': ?kmsKeyName,
      'location': ?location,
      'name': ?name,
      'serviceAccountId': ?serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocation: pulumi.decodeOptional(
        map['defaultStorageLocation'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeOptional(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
