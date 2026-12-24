// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_servers_db_server.dart';

/// Result data returned by getDbServers.
class const GetDbServersResult({
  final String? cloudExadataInfrastructureId,

  /// the list of DB servers along with their properties.
  final List<GetDbServersDbServer>? dbServers,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'dbServers': ?switch (dbServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbServersDbServer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureId: pulumi.decodeOptional(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      dbServers: pulumi.decodeOptional(
        map['dbServers'],
        (value) => pulumi.decodeObjectList(value, GetDbServersDbServer.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
