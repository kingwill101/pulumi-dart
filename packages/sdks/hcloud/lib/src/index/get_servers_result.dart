// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_servers_server.dart';

/// Result data returned by getServers.
class const GetServersResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (list) List of all matching servers. See `data.hcloud_server` for schema.
  final List<GetServersServer>? servers,
  final String? withSelector,
  final List<String>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'servers': ?switch (servers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServersServer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      servers: pulumi.decodeOptional(
        map['servers'],
        (value) => pulumi.decodeObjectList(value, GetServersServer.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
