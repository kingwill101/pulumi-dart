// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_cloud_edge_management_role_args_doc}
/// The set of arguments for CloudEdgeManagementRole.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_cloud_edge_management_role_args_doc}
class const CloudEdgeManagementRoleArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Role type.
  /// Expected value is 'CloudEdgeManagement'.
  required final pulumi.Input<String> kind,

  /// The role name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Role status.
  required final pulumi.Input<dynamic> roleStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'kind': kind,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'roleStatus': roleStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeInput(map['roleStatus'], (value) => value),
    );
  }
}
