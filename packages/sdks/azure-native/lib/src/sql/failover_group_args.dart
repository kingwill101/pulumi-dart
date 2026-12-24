// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_read_only_endpoint.dart';
import 'failover_group_read_write_endpoint.dart';
import 'partner_info.dart';

/// {@template pulumi_sql_failover_group_args_doc}
/// The set of arguments for FailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_failover_group_args_doc}
class const FailoverGroupArgs({
  /// List of databases in the failover group.
  final pulumi.Input<List<String>?>? databases,

  /// The name of the failover group.
  final pulumi.Input<String?>? failoverGroupName,

  /// List of partner server information for the failover group.
  required final pulumi.Input<List<PartnerInfo>> partnerServers,

  /// Read-only endpoint of the failover group instance.
  final pulumi.Input<FailoverGroupReadOnlyEndpoint?>? readOnlyEndpoint,

  /// Read-write endpoint of the failover group instance.
  required final pulumi.Input<FailoverGroupReadWriteEndpoint> readWriteEndpoint,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Databases secondary type on partner server.
  final pulumi.Input<dynamic>? secondaryType,

  /// The name of the server containing the failover group.
  required final pulumi.Input<String> serverName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': ?databases,
      'failoverGroupName': ?failoverGroupName,
      'partnerServers':
          pulumi.Input.mapInputValue<
            List<PartnerInfo>,
            List<Map<String, dynamic>>
          >(
            partnerServers,
            (value) =>
                pulumi.Input.encodeList<PartnerInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'readOnlyEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            FailoverGroupReadOnlyEndpoint,
            Map<String, dynamic>
          >(readOnlyEndpoint, (value) => value.toMap()),
      'readWriteEndpoint':
          pulumi.Input.mapInputValue<
            FailoverGroupReadWriteEndpoint,
            Map<String, dynamic>
          >(readWriteEndpoint, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'secondaryType': ?secondaryType,
      'serverName': serverName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failoverGroupName: pulumi.decodeOptionalInput(
        map['failoverGroupName'],
        pulumi.decodeString,
      ),
      partnerServers: pulumi.decodeInput(
        map['partnerServers'],
        (value) => pulumi.decodeObjectList(value, PartnerInfo.fromMap),
      ),
      readOnlyEndpoint: pulumi.decodeOptionalObjectInput(
        map['readOnlyEndpoint'],
        FailoverGroupReadOnlyEndpoint.fromMap,
      ),
      readWriteEndpoint: pulumi.decodeObjectInput(
        map['readWriteEndpoint'],
        FailoverGroupReadWriteEndpoint.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryType: pulumi.decodeOptionalInput(
        map['secondaryType'],
        (value) => value,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
