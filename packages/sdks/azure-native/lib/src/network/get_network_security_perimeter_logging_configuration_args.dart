// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_security_perimeter_logging_configuration_args_doc}
/// Arguments for getNetworkSecurityPerimeterLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_security_perimeter_logging_configuration_args_doc}
class const GetNetworkSecurityPerimeterLoggingConfigurationArgs({
  /// The name of the NSP logging configuration. Accepts 'instance' as name.
  required final pulumi.Input<String> loggingConfigurationName,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfigurationName': loggingConfigurationName,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfigurationName: pulumi.decodeInput(
        map['loggingConfigurationName'],
        pulumi.decodeString,
      ),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
