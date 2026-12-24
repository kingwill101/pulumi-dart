// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationSettings.
class const GetOrganizationSettingsResult({
  final String? defaultStorageLocation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,
  final String? location,
  final String? name,
  final String? organization,
  final String? serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocation': ?defaultStorageLocation,
      'id': ?id,
      'kmsKeyName': ?kmsKeyName,
      'location': ?location,
      'name': ?name,
      'organization': ?organization,
      'serviceAccountId': ?serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocation: pulumi.decodeOptional(
        map['defaultStorageLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      serviceAccountId: pulumi.decodeOptional(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
