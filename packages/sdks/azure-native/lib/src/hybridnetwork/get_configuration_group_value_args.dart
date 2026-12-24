// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_configuration_group_value_args_doc}
/// Arguments for getConfigurationGroupValue.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_configuration_group_value_args_doc}
class const GetConfigurationGroupValueArgs({
  /// The name of the configuration group value.
  required final pulumi.Input<String> configurationGroupValueName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupValueName': configurationGroupValueName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupValueName: pulumi.decodeInput(
        map['configurationGroupValueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
