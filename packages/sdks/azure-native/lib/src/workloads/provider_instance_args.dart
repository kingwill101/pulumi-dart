// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_provider_instance_args_doc}
/// The set of arguments for ProviderInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_provider_instance_args_doc}
class const ProviderInstanceArgs({
  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// Name of the provider instance.
  final pulumi.Input<String?>? providerInstanceName,

  /// Defines the provider specific properties.
  final pulumi.Input<dynamic>? providerSettings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'providerInstanceName': ?providerInstanceName,
      'providerSettings': ?providerSettings,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      providerInstanceName: pulumi.decodeOptionalInput(
        map['providerInstanceName'],
        pulumi.decodeString,
      ),
      providerSettings: pulumi.decodeOptionalInput(
        map['providerSettings'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
