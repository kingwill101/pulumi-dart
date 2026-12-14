// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetDirectoryWorkspaceCreationProperty {
  /// Identifier of your custom security group. Should relate to the same VPC, where WorkSpaces reside in.
  final pulumi.Input<String> customSecurityGroupId;
  /// Default organizational unit (OU) for your WorkSpace directories.
  final pulumi.Input<String> defaultOu;
  /// Whether internet access is enabled for your WorkSpaces.
  final pulumi.Input<bool> enableInternetAccess;
  /// Whether maintenance mode is enabled for your WorkSpaces. For more information, see [WorkSpace Maintenance](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html).
  final pulumi.Input<bool> enableMaintenanceMode;
  /// Whether users are local administrators of their WorkSpaces.
  final pulumi.Input<bool> userEnabledAsLocalAdministrator;

  /// Creates a new [GetDirectoryWorkspaceCreationProperty].
  /// [customSecurityGroupId] Identifier of your custom security group. Should relate to the same VPC, where WorkSpaces reside in.
  /// [defaultOu] Default organizational unit (OU) for your WorkSpace directories.
  /// [enableInternetAccess] Whether internet access is enabled for your WorkSpaces.
  /// [enableMaintenanceMode] Whether maintenance mode is enabled for your WorkSpaces. For more information, see [WorkSpace Maintenance](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html).
  /// [userEnabledAsLocalAdministrator] Whether users are local administrators of their WorkSpaces.
  const GetDirectoryWorkspaceCreationProperty({
    required this.customSecurityGroupId,
    required this.defaultOu,
    required this.enableInternetAccess,
    required this.enableMaintenanceMode,
    required this.userEnabledAsLocalAdministrator,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSecurityGroupId': customSecurityGroupId,
      'defaultOu': defaultOu,
      'enableInternetAccess': enableInternetAccess,
      'enableMaintenanceMode': enableMaintenanceMode,
      'userEnabledAsLocalAdministrator': userEnabledAsLocalAdministrator,
    };
  }

  factory GetDirectoryWorkspaceCreationProperty.fromMap(Map<String, dynamic> map) {
    return GetDirectoryWorkspaceCreationProperty(
      customSecurityGroupId: pulumi.Input.fromValue(map['customSecurityGroupId'] as String),
      defaultOu: pulumi.Input.fromValue(map['defaultOu'] as String),
      enableInternetAccess: pulumi.Input.fromValue(map['enableInternetAccess'] as bool),
      enableMaintenanceMode: pulumi.Input.fromValue(map['enableMaintenanceMode'] as bool),
      userEnabledAsLocalAdministrator: pulumi.Input.fromValue(map['userEnabledAsLocalAdministrator'] as bool),
    );
  }
}
