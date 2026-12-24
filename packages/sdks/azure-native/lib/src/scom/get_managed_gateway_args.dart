// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scom_get_managed_gateway_args_doc}
/// Arguments for getManagedGateway.
/// {@endtemplate}
/// {@macro pulumi_scom_get_managed_gateway_args_doc}
class const GetManagedGatewayArgs({
  /// Name of the SCOM managed instance.
  required final pulumi.Input<String> instanceName,

  /// The gateway resource name.
  required final pulumi.Input<String> managedGatewayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'managedGatewayName': managedGatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      managedGatewayName: pulumi.decodeInput(
        map['managedGatewayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
