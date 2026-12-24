// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_info.dart';

/// {@template pulumi_sql_server_trust_group_args_doc}
/// The set of arguments for ServerTrustGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_server_trust_group_args_doc}
class const ServerTrustGroupArgs({
  /// Group members information for the server trust group.
  required final pulumi.Input<List<ServerInfo>> groupMembers,

  /// The name of the region where the resource is located.
  required final pulumi.Input<String> locationName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server trust group.
  final pulumi.Input<String?>? serverTrustGroupName,

  /// Trust scope of the server trust group.
  required final pulumi.Input<List<dynamic>> trustScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupMembers':
          pulumi.Input.mapInputValue<
            List<ServerInfo>,
            List<Map<String, dynamic>>
          >(
            groupMembers,
            (value) =>
                pulumi.Input.encodeList<ServerInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'locationName': locationName,
      'resourceGroupName': resourceGroupName,
      'serverTrustGroupName': ?serverTrustGroupName,
      'trustScopes': trustScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupMembers: pulumi.decodeInput(
        map['groupMembers'],
        (value) => pulumi.decodeObjectList(value, ServerInfo.fromMap),
      ),
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverTrustGroupName: pulumi.decodeOptionalInput(
        map['serverTrustGroupName'],
        pulumi.decodeString,
      ),
      trustScopes: pulumi.decodeInput(
        map['trustScopes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
