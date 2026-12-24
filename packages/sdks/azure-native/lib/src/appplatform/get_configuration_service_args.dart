// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_configuration_service_args_doc}
/// Arguments for getConfigurationService.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_configuration_service_args_doc}
class const GetConfigurationServiceArgs({
  /// The name of Application Configuration Service.
  required final pulumi.Input<String> configurationServiceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationServiceName': configurationServiceName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationServiceName: pulumi.decodeInput(
        map['configurationServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
