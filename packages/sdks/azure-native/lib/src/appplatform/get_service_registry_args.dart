// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_service_registry_args_doc}
/// Arguments for getServiceRegistry.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_service_registry_args_doc}
class const GetServiceRegistryArgs({
  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// The name of Service Registry.
  required final pulumi.Input<String> serviceRegistryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'serviceRegistryName': serviceRegistryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceRegistryName: pulumi.decodeInput(
        map['serviceRegistryName'],
        pulumi.decodeString,
      ),
    );
  }
}
