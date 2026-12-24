// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_management_server_management_uri.dart';
import 'get_management_server_network.dart';

/// Result data returned by getManagementServer.
class const GetManagementServerResult({
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final List<GetManagementServerManagementUri>? managementUris,
  final String? name,
  final List<GetManagementServerNetwork>? networks,
  final String? oauth2ClientId,
  final String? project,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'location': ?location,
      'managementUris': ?switch (managementUris) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagementServerManagementUri,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagementServerNetwork,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'oauth2ClientId': ?oauth2ClientId,
      'project': ?project,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementUris: pulumi.decodeOptional(
        map['managementUris'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagementServerManagementUri.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagementServerNetwork.fromMap),
      ),
      oauth2ClientId: pulumi.decodeOptional(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
