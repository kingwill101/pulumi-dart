// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_info_response.dart';

/// Result data returned by getServerTrustGroup.
class const GetServerTrustGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Group members information for the server trust group.
  final List<ServerInfoResponse>? groupMembers,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Trust scope of the server trust group.
  final List<String>? trustScopes,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'groupMembers': ?switch (groupMembers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ServerInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'name': ?name,
      'trustScopes': ?trustScopes,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      groupMembers: pulumi.decodeOptional(
        map['groupMembers'],
        (value) => pulumi.decodeObjectList(value, ServerInfoResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      trustScopes: pulumi.decodeOptional(
        map['trustScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
