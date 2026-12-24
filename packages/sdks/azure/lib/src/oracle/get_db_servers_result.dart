// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_servers_db_server.dart';

/// Result data returned by getDbServers.
class const GetDbServersResult({
  final String? cloudExadataInfrastructureName,

  /// A `dbServers` block as defined below.
  final List<GetDbServersDbServer>? dbServers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureName': ?cloudExadataInfrastructureName,
      'dbServers': ?switch (dbServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbServersDbServer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureName: pulumi.decodeOptional(
        map['cloudExadataInfrastructureName'],
        pulumi.decodeString,
      ),
      dbServers: pulumi.decodeOptional(
        map['dbServers'],
        (value) => pulumi.decodeObjectList(value, GetDbServersDbServer.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
