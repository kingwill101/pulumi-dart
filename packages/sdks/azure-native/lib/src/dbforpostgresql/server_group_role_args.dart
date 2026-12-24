// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_server_group_role_args_doc}
/// The set of arguments for ServerGroupRole.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_server_group_role_args_doc}
class ServerGroupRoleArgs {
  /// The name of the cluster.
  final pulumi.Input<String> clusterName;

  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String> objectId;

  /// The password of the cluster role. If an identity is used, password will not be required.
  final pulumi.Input<String?>? password;
  final pulumi.Input<dynamic> principalType;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the cluster role.
  final pulumi.Input<String?>? roleName;
  final pulumi.Input<dynamic>? roleType;

  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String?>? tenantId;

  /// Creates a new [ServerGroupRoleArgs].
  /// [clusterName] The name of the cluster.
  /// [objectId] A type definition that refers the id to an Azure Resource Manager resource.
  /// [password] The password of the cluster role. If an identity is used, password will not be required.
  /// [principalType] Required.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [roleName] The name of the cluster role.
  /// [roleType] Optional.
  /// [tenantId] A type definition that refers the id to an Azure Resource Manager resource.
  new({
    required this.clusterName,
    required this.objectId,
    this.password,
    required this.principalType,
    required this.resourceGroupName,
    this.roleName,
    pulumi.Input<dynamic>? roleType,
    this.tenantId,
  }) : roleType = roleType ?? pulumi.Input.fromValue('user');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'objectId': objectId,
      'password': ?password,
      'principalType': principalType,
      'resourceGroupName': resourceGroupName,
      'roleName': ?roleName,
      'roleType': ?roleType,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeInput(map['principalType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(map['roleType'], (value) => value),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
