// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_managed_instance_azure_adonly_authentication_args_doc}
/// Arguments for getManagedInstanceAzureADOnlyAuthentication.
/// {@endtemplate}
/// {@macro pulumi_sql_get_managed_instance_azure_adonly_authentication_args_doc}
class const GetManagedInstanceAzureADOnlyAuthenticationArgs({
  /// The name of server azure active directory only authentication.
  required final pulumi.Input<String> authenticationName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationName': authenticationName,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationName: pulumi.decodeInput(
        map['authenticationName'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
