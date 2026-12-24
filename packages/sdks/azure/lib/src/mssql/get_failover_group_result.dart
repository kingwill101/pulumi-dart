// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_failover_group_partner_server.dart';
import 'get_failover_group_read_write_endpoint_failover_policy.dart';

/// Result data returned by getFailoverGroup.
class const GetFailoverGroupResult({
  /// A set of database names in the Failover Group.
  final List<String>? databases,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// A `partnerServer` block as defined below.
  final List<GetFailoverGroupPartnerServer>? partnerServers,

  /// A `readWriteEndpointFailoverPolicy` block as defined below.
  final List<GetFailoverGroupReadWriteEndpointFailoverPolicy>?
  readWriteEndpointFailoverPolicies,

  /// Whether failover is enabled for the readonly endpoint.
  final bool? readonlyEndpointFailoverPolicyEnabled,
  final String? serverId,

  /// A mapping of tags which are assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': ?databases,
      'id': ?id,
      'name': ?name,
      'partnerServers': ?switch (partnerServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFailoverGroupPartnerServer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'readWriteEndpointFailoverPolicies':
          ?switch (readWriteEndpointFailoverPolicies) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetFailoverGroupReadWriteEndpointFailoverPolicy,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'readonlyEndpointFailoverPolicyEnabled':
          ?readonlyEndpointFailoverPolicyEnabled,
      'serverId': ?serverId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerServers: pulumi.decodeOptional(
        map['partnerServers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFailoverGroupPartnerServer.fromMap,
        ),
      ),
      readWriteEndpointFailoverPolicies: pulumi.decodeOptional(
        map['readWriteEndpointFailoverPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFailoverGroupReadWriteEndpointFailoverPolicy.fromMap,
        ),
      ),
      readonlyEndpointFailoverPolicyEnabled: pulumi.decodeOptional(
        map['readonlyEndpointFailoverPolicyEnabled'],
        pulumi.decodeBool,
      ),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
