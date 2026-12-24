// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acl_response.dart';
import 'iscsi_lun_response.dart';
import 'system_metadata_response.dart';

/// Result data returned by getIscsiTarget.
class const GetIscsiTargetResult({
  /// Mode for Target connectivity.
  final String? aclMode,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of private IPv4 addresses to connect to the iSCSI Target.
  final List<String>? endpoints,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// List of LUNs to be exposed through iSCSI Target.
  final List<IscsiLunResponse>? luns,

  /// Azure resource id. Indicates if this resource is managed by another Azure resource.
  final String? managedBy,

  /// List of Azure resource ids that manage this resource.
  final List<String>? managedByExtended,

  /// The name of the resource
  final String? name,

  /// The port used by iSCSI Target portal group.
  final int? port,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// List of identifiers for active sessions on the iSCSI target
  final List<String>? sessions,

  /// Access Control List (ACL) for an iSCSI Target; defines LUN masking policy
  final List<AclResponse>? staticAcls,

  /// Operational status of the iSCSI Target.
  final String? status,

  /// Resource metadata required by ARM RPC
  final SystemMetadataResponse? systemData,

  /// iSCSI Target IQN (iSCSI Qualified Name); example: "iqn.2005-03.org.iscsi:server".
  final String? targetIqn,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclMode': ?aclMode,
      'azureApiVersion': ?azureApiVersion,
      'endpoints': ?endpoints,
      'id': ?id,
      'luns': ?switch (luns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IscsiLunResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'managedBy': ?managedBy,
      'managedByExtended': ?managedByExtended,
      'name': ?name,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'sessions': ?sessions,
      'staticAcls': ?switch (staticAcls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AclResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'targetIqn': ?targetIqn,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclMode: pulumi.decodeOptional(map['aclMode'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      luns: pulumi.decodeOptional(
        map['luns'],
        (value) => pulumi.decodeObjectList(value, IscsiLunResponse.fromMap),
      ),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managedByExtended: pulumi.decodeOptional(
        map['managedByExtended'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sessions: pulumi.decodeOptional(
        map['sessions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      staticAcls: pulumi.decodeOptional(
        map['staticAcls'],
        (value) => pulumi.decodeObjectList(value, AclResponse.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemMetadataResponse.fromMap,
      ),
      targetIqn: pulumi.decodeOptional(map['targetIqn'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
