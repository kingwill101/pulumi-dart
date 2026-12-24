// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_replication_link_args_doc}
/// The set of arguments for ReplicationLink.
/// {@endtemplate}
/// {@macro pulumi_sql_replication_link_args_doc}
class const ReplicationLinkArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,
  final pulumi.Input<String?>? linkId,

  /// Link type (GEO, NAMED, STANDBY). Update operation does not support NAMED.
  final pulumi.Input<dynamic>? linkType,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'linkId': ?linkId,
      'linkType': ?linkType,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      linkType: pulumi.decodeOptionalInput(map['linkType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
