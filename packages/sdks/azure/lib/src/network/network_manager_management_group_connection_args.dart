// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_management_group_connection_network_manager_management_group_connection_args_doc}
/// The set of arguments for NetworkManagerManagementGroupConnection.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_management_group_connection_network_manager_management_group_connection_args_doc}
class const NetworkManagerManagementGroupConnectionArgs({
  /// A description of the Network Manager Management Group Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the ID of the target Management Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managementGroupId,

  /// Specifies the name which should be used for this Network Manager Management Group Connection. Changing this forces a new Network Manager Management Group Connection to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager which the Management Group is connected to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'managementGroupId': managementGroupId,
      'name': ?name,
      'networkManagerId': networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
