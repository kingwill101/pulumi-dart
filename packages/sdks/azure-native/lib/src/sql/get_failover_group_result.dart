// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_read_only_endpoint_response.dart';
import 'failover_group_read_write_endpoint_response.dart';
import 'partner_info_response.dart';

/// Result data returned by getFailoverGroup.
class const GetFailoverGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of databases in the failover group.
  final List<String>? databases,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// List of partner server information for the failover group.
  final List<PartnerInfoResponse>? partnerServers,

  /// Read-only endpoint of the failover group instance.
  final FailoverGroupReadOnlyEndpointResponse? readOnlyEndpoint,

  /// Read-write endpoint of the failover group instance.
  final FailoverGroupReadWriteEndpointResponse? readWriteEndpoint,

  /// Local replication role of the failover group instance.
  final String? replicationRole,

  /// Replication state of the failover group instance.
  final String? replicationState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databases': ?databases,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'partnerServers': ?switch (partnerServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PartnerInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'readOnlyEndpoint': ?readOnlyEndpoint?.toMap(),
      'readWriteEndpoint': ?readWriteEndpoint?.toMap(),
      'replicationRole': ?replicationRole,
      'replicationState': ?replicationState,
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
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerServers: pulumi.decodeOptional(
        map['partnerServers'],
        (value) => pulumi.decodeObjectList(value, PartnerInfoResponse.fromMap),
      ),
      readOnlyEndpoint: pulumi.decodeNullableObject(
        map['readOnlyEndpoint'],
        FailoverGroupReadOnlyEndpointResponse.fromMap,
      ),
      readWriteEndpoint: pulumi.decodeNullableObject(
        map['readWriteEndpoint'],
        FailoverGroupReadWriteEndpointResponse.fromMap,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      replicationState: pulumi.decodeOptional(
        map['replicationState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
