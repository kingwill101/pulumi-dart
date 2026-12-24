// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_service_properties.dart';

/// {@template pulumi_appplatform_configuration_service_args_doc}
/// The set of arguments for ConfigurationService.
/// {@endtemplate}
/// {@macro pulumi_appplatform_configuration_service_args_doc}
class const ConfigurationServiceArgs({
  /// The name of Application Configuration Service.
  final pulumi.Input<String?>? configurationServiceName,

  /// Application Configuration Service properties payload
  final pulumi.Input<ConfigurationServiceProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationServiceName': ?configurationServiceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationServiceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationServiceName: pulumi.decodeOptionalInput(
        map['configurationServiceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConfigurationServiceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
