// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsp_logging_configuration_properties.dart';

/// {@template pulumi_network_network_security_perimeter_logging_configuration_args_doc}
/// The set of arguments for NetworkSecurityPerimeterLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_network_security_perimeter_logging_configuration_args_doc}
class const NetworkSecurityPerimeterLoggingConfigurationArgs({
  /// The name of the NSP logging configuration. Accepts 'instance' as name.
  final pulumi.Input<String?>? loggingConfigurationName,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// Properties of the NSP logging configuration.
  final pulumi.Input<NspLoggingConfigurationProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfigurationName': ?loggingConfigurationName,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NspLoggingConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfigurationName: pulumi.decodeOptionalInput(
        map['loggingConfigurationName'],
        pulumi.decodeString,
      ),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NspLoggingConfigurationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
