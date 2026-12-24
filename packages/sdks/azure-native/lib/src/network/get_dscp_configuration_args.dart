// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_dscp_configuration_args_doc}
/// Arguments for getDscpConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_dscp_configuration_args_doc}
class const GetDscpConfigurationArgs({
  /// The name of the resource.
  required final pulumi.Input<String> dscpConfigurationName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dscpConfigurationName': dscpConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dscpConfigurationName: pulumi.decodeInput(
        map['dscpConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
