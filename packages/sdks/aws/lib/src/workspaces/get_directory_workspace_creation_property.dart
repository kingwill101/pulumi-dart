// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryWorkspaceCreationProperty({
  /// Identifier of your custom security group. Should relate to the same VPC, where WorkSpaces reside in.
  required final pulumi.Input<String> customSecurityGroupId,

  /// Default organizational unit (OU) for your WorkSpace directories.
  required final pulumi.Input<String> defaultOu,

  /// Whether internet access is enabled for your WorkSpaces.
  required final pulumi.Input<bool> enableInternetAccess,

  /// Whether maintenance mode is enabled for your WorkSpaces. For more information, see [WorkSpace Maintenance](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html).
  required final pulumi.Input<bool> enableMaintenanceMode,

  /// Whether users are local administrators of their WorkSpaces.
  required final pulumi.Input<bool> userEnabledAsLocalAdministrator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSecurityGroupId': customSecurityGroupId,
      'defaultOu': defaultOu,
      'enableInternetAccess': enableInternetAccess,
      'enableMaintenanceMode': enableMaintenanceMode,
      'userEnabledAsLocalAdministrator': userEnabledAsLocalAdministrator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSecurityGroupId: pulumi.decodeInput(
        map['customSecurityGroupId'],
        pulumi.decodeString,
      ),
      defaultOu: pulumi.decodeInput(map['defaultOu'], pulumi.decodeString),
      enableInternetAccess: pulumi.decodeInput(
        map['enableInternetAccess'],
        pulumi.decodeBool,
      ),
      enableMaintenanceMode: pulumi.decodeInput(
        map['enableMaintenanceMode'],
        pulumi.decodeBool,
      ),
      userEnabledAsLocalAdministrator: pulumi.decodeInput(
        map['userEnabledAsLocalAdministrator'],
        pulumi.decodeBool,
      ),
    );
  }
}
