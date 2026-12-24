// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_partner_server.dart';
import 'failover_group_read_write_endpoint_failover_policy.dart';

/// Input properties used for looking up and filtering FailoverGroup resources.
class const FailoverGroupState({
  /// A set of database names to include in the failover group.
  final pulumi.Input<List<String>?>? databases,

  /// The name of the Failover Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `partnerServer` block as defined below.
  final pulumi.Input<List<FailoverGroupPartnerServer>?>? partnerServers,

  /// A `readWriteEndpointFailoverPolicy` block as defined below.
  final pulumi.Input<FailoverGroupReadWriteEndpointFailoverPolicy?>?
  readWriteEndpointFailoverPolicy,

  /// Whether failover is enabled for the readonly endpoint. Defaults to `false`.
  final pulumi.Input<bool?>? readonlyEndpointFailoverPolicyEnabled,

  /// The ID of the primary SQL Server on which to create the failover group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serverId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': ?databases,
      'name': ?name,
      'partnerServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<FailoverGroupPartnerServer>,
            List<Map<String, dynamic>>
          >(
            partnerServers,
            (value) =>
                pulumi.Input.encodeList<
                  FailoverGroupPartnerServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readWriteEndpointFailoverPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FailoverGroupReadWriteEndpointFailoverPolicy,
            Map<String, dynamic>
          >(readWriteEndpointFailoverPolicy, (value) => value.toMap()),
      'readonlyEndpointFailoverPolicyEnabled':
          ?readonlyEndpointFailoverPolicyEnabled,
      'serverId': ?serverId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerServers: pulumi.decodeOptionalInput(
        map['partnerServers'],
        (value) =>
            pulumi.decodeObjectList(value, FailoverGroupPartnerServer.fromMap),
      ),
      readWriteEndpointFailoverPolicy: pulumi.decodeOptionalObjectInput(
        map['readWriteEndpointFailoverPolicy'],
        FailoverGroupReadWriteEndpointFailoverPolicy.fromMap,
      ),
      readonlyEndpointFailoverPolicyEnabled: pulumi.decodeOptionalInput(
        map['readonlyEndpointFailoverPolicyEnabled'],
        pulumi.decodeBool,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
