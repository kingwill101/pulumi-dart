// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_management_group_network_manager_connection_args_doc}
/// Arguments for getManagementGroupNetworkManagerConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_management_group_network_manager_connection_args_doc}
class const GetManagementGroupNetworkManagerConnectionArgs({
  /// The management group Id which uniquely identify the Microsoft Azure management group.
  required final pulumi.Input<String> managementGroupId,

  /// Name for the network manager connection.
  required final pulumi.Input<String> networkManagerConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'networkManagerConnectionName': networkManagerConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      networkManagerConnectionName: pulumi.decodeInput(
        map['networkManagerConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
