// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_database_response.dart';

/// Optional set of properties to configure geo replication for this database.
class const DatabasePropertiesResponseGeoReplication({
  /// Name for the group of linked database resources
  final pulumi.Input<String?>? groupNickname,

  /// List of database resources to link with this database
  final pulumi.Input<List<LinkedDatabaseResponse>?>? linkedDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupNickname': ?groupNickname,
      'linkedDatabases':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedDatabaseResponse>,
            List<Map<String, dynamic>>
          >(
            linkedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedDatabaseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupNickname: pulumi.decodeOptionalInput(
        map['groupNickname'],
        pulumi.decodeString,
      ),
      linkedDatabases: pulumi.decodeOptionalInput(
        map['linkedDatabases'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedDatabaseResponse.fromMap),
      ),
    );
  }
}
