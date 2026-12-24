// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_resiliency_policy_configuration.dart';

/// {@template pulumi_app_dapr_component_resiliency_policy_args_doc}
/// The set of arguments for DaprComponentResiliencyPolicy.
/// {@endtemplate}
/// {@macro pulumi_app_dapr_component_resiliency_policy_args_doc}
class const DaprComponentResiliencyPolicyArgs({
  /// Name of the Dapr Component.
  required final pulumi.Input<String> componentName,

  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// The optional inbound component resiliency policy configuration
  final pulumi.Input<DaprComponentResiliencyPolicyConfiguration?>?
  inboundPolicy,

  /// Name of the Dapr Component Resiliency Policy.
  final pulumi.Input<String?>? name,

  /// The optional outbound component resiliency policy configuration
  final pulumi.Input<DaprComponentResiliencyPolicyConfiguration?>?
  outboundPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'environmentName': environmentName,
      'inboundPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyConfiguration,
            Map<String, dynamic>
          >(inboundPolicy, (value) => value.toMap()),
      'name': ?name,
      'outboundPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyConfiguration,
            Map<String, dynamic>
          >(outboundPolicy, (value) => value.toMap()),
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
      inboundPolicy: pulumi.decodeOptionalObjectInput(
        map['inboundPolicy'],
        DaprComponentResiliencyPolicyConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundPolicy: pulumi.decodeOptionalObjectInput(
        map['outboundPolicy'],
        DaprComponentResiliencyPolicyConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
