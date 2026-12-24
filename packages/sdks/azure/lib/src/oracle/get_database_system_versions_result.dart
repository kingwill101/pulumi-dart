// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_system_versions_version.dart';

/// Result data returned by getDatabaseSystemVersions.
class const GetDatabaseSystemVersionsResult({
  final bool? databaseSoftwareImageSupported,
  final String? databaseSystemShape,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? shapeFamily,
  final String? storageManagement,
  final bool? upgradeSupported,

  /// A `versions` block as defined below.
  final List<GetDatabaseSystemVersionsVersion>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseSoftwareImageSupported': ?databaseSoftwareImageSupported,
      'databaseSystemShape': ?databaseSystemShape,
      'id': ?id,
      'location': ?location,
      'shapeFamily': ?shapeFamily,
      'storageManagement': ?storageManagement,
      'upgradeSupported': ?upgradeSupported,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseSystemVersionsVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseSoftwareImageSupported: pulumi.decodeOptional(
        map['databaseSoftwareImageSupported'],
        pulumi.decodeBool,
      ),
      databaseSystemShape: pulumi.decodeOptional(
        map['databaseSystemShape'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      shapeFamily: pulumi.decodeOptional(
        map['shapeFamily'],
        pulumi.decodeString,
      ),
      storageManagement: pulumi.decodeOptional(
        map['storageManagement'],
        pulumi.decodeString,
      ),
      upgradeSupported: pulumi.decodeOptional(
        map['upgradeSupported'],
        pulumi.decodeBool,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseSystemVersionsVersion.fromMap,
        ),
      ),
    );
  }
}
