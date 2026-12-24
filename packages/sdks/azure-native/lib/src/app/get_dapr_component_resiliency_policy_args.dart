// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_dapr_component_resiliency_policy_args_doc}
/// Arguments for getDaprComponentResiliencyPolicy.
/// {@endtemplate}
/// {@macro pulumi_app_get_dapr_component_resiliency_policy_args_doc}
class const GetDaprComponentResiliencyPolicyArgs({
  /// Name of the Dapr Component.
  required final pulumi.Input<String> componentName,

  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the Dapr Component Resiliency Policy.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'environmentName': environmentName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
