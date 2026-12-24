// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedDatabase.
class const GetManagedDatabaseResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Collation of the metadata catalog.
  final String? catalogCollation,

  /// Collation of the managed database.
  final String? collation,

  /// Creation date of the database.
  final String? creationDate,

  /// Geo paired region.
  final String? defaultSecondaryLocation,

  /// Earliest restore point in time for point in time restore.
  final String? earliestRestorePoint,

  /// Instance Failover Group resource identifier that this managed database belongs to.
  final String? failoverGroupId,

  /// Resource ID.
  final String? id,

  /// Whether or not this database is a ledger database, which means all tables in the database are ledger tables. Note: the value of this property cannot be changed after the database has been created.
  final bool? isLedgerOn,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Status of the database.
  final String? status,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'catalogCollation': ?catalogCollation,
      'collation': ?collation,
      'creationDate': ?creationDate,
      'defaultSecondaryLocation': ?defaultSecondaryLocation,
      'earliestRestorePoint': ?earliestRestorePoint,
      'failoverGroupId': ?failoverGroupId,
      'id': ?id,
      'isLedgerOn': ?isLedgerOn,
      'location': ?location,
      'name': ?name,
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      catalogCollation: pulumi.decodeOptional(
        map['catalogCollation'],
        pulumi.decodeString,
      ),
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      defaultSecondaryLocation: pulumi.decodeOptional(
        map['defaultSecondaryLocation'],
        pulumi.decodeString,
      ),
      earliestRestorePoint: pulumi.decodeOptional(
        map['earliestRestorePoint'],
        pulumi.decodeString,
      ),
      failoverGroupId: pulumi.decodeOptional(
        map['failoverGroupId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isLedgerOn: pulumi.decodeOptional(map['isLedgerOn'], pulumi.decodeBool),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
