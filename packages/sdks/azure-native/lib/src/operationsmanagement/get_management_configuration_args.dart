// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationsmanagement_get_management_configuration_args_doc}
/// Arguments for getManagementConfiguration.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_get_management_configuration_args_doc}
class const GetManagementConfigurationArgs({
  /// User Management Configuration Name.
  required final pulumi.Input<String> managementConfigurationName,

  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementConfigurationName': managementConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementConfigurationName: pulumi.decodeInput(
        map['managementConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
