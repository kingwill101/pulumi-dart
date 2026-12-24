// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_provider_instance_args_doc}
/// Arguments for getProviderInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_provider_instance_args_doc}
class const GetProviderInstanceArgs({
  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// Name of the provider instance.
  required final pulumi.Input<String> providerInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'providerInstanceName': providerInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      providerInstanceName: pulumi.decodeInput(
        map['providerInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
