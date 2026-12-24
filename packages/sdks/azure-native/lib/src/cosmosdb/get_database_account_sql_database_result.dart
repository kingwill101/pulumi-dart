// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseAccountSqlDatabase.
class const GetDatabaseAccountSqlDatabaseResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A system generated property that specified the addressable path of the collections resource.
  final String? colls,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  final String? etag,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The location of the resource group to which the resource belongs.
  final String? location,

  /// The name of the database account.
  final String? name,

  /// A system generated property. A unique identifier.
  final String? rid,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final Map<String, String>? tags,

  /// A system generated property that denotes the last updated timestamp of the resource.
  final dynamic ts,

  /// The type of Azure resource.
  final String? type,

  /// A system generated property that specifies the addressable path of the users resource.
  final String? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'colls': ?colls,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'rid': ?rid,
      'tags': ?tags,
      'ts': ?ts,
      'type': ?type,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      colls: pulumi.decodeOptional(map['colls'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rid: pulumi.decodeOptional(map['rid'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ts: pulumi.decodeOptional(map['ts'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      users: pulumi.decodeOptional(map['users'], pulumi.decodeString),
    );
  }
}
