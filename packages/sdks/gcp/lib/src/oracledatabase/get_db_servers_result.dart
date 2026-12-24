// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_servers_db_server.dart';

/// Result data returned by getDbServers.
class const GetDbServersResult({
  final String? cloudExadataInfrastructure,
  final List<GetDbServersDbServer>? dbServers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructure': ?cloudExadataInfrastructure,
      'dbServers': ?switch (dbServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbServersDbServer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructure: pulumi.decodeOptional(
        map['cloudExadataInfrastructure'],
        pulumi.decodeString,
      ),
      dbServers: pulumi.decodeOptional(
        map['dbServers'],
        (value) => pulumi.decodeObjectList(value, GetDbServersDbServer.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
