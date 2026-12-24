// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryWorkspaceCreationProperties({
  /// Identifier of your custom security group. Should relate to the same VPC, where WorkSpaces reside in.
  final pulumi.Input<String?>? customSecurityGroupId,

  /// Default organizational unit (OU) for your WorkSpace directories. Should conform `"OU=&lt;value&gt;,DC=&lt;value&gt;,...,DC=&lt;value&gt;"` pattern.
  final pulumi.Input<String?>? defaultOu,

  /// Whether internet access is enabled for your WorkSpaces.
  final pulumi.Input<bool?>? enableInternetAccess,

  /// Whether maintenance mode is enabled for your WorkSpaces. Valid only if `workspaceType` is set to `PERSONAL`.
  final pulumi.Input<bool?>? enableMaintenanceMode,

  /// Whether users are local administrators of their WorkSpaces. Valid only if `workspaceType` is set to `PERSONAL`.
  final pulumi.Input<bool?>? userEnabledAsLocalAdministrator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSecurityGroupId': ?customSecurityGroupId,
      'defaultOu': ?defaultOu,
      'enableInternetAccess': ?enableInternetAccess,
      'enableMaintenanceMode': ?enableMaintenanceMode,
      'userEnabledAsLocalAdministrator': ?userEnabledAsLocalAdministrator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSecurityGroupId: pulumi.decodeOptionalInput(
        map['customSecurityGroupId'],
        pulumi.decodeString,
      ),
      defaultOu: pulumi.decodeOptionalInput(
        map['defaultOu'],
        pulumi.decodeString,
      ),
      enableInternetAccess: pulumi.decodeOptionalInput(
        map['enableInternetAccess'],
        pulumi.decodeBool,
      ),
      enableMaintenanceMode: pulumi.decodeOptionalInput(
        map['enableMaintenanceMode'],
        pulumi.decodeBool,
      ),
      userEnabledAsLocalAdministrator: pulumi.decodeOptionalInput(
        map['userEnabledAsLocalAdministrator'],
        pulumi.decodeBool,
      ),
    );
  }
}
