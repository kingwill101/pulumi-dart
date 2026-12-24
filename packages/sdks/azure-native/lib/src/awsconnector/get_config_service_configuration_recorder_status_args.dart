// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_awsconnector_get_config_service_configuration_recorder_status_args_doc}
/// Arguments for getConfigServiceConfigurationRecorderStatus.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_get_config_service_configuration_recorder_status_args_doc}
class const GetConfigServiceConfigurationRecorderStatusArgs({
  /// Name of ConfigServiceConfigurationRecorderStatus
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
