// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_kubernetes_network_function_template.dart';

/// Containerized network function network function definition version properties.
class const ContainerizedNetworkFunctionDefinitionVersion({
  /// The deployment parameters of the network function definition version.
  final pulumi.Input<String?>? deployParameters,

  /// The network function definition version description.
  final pulumi.Input<String?>? description,

  /// Containerized network function template.
  final pulumi.Input<AzureArcKubernetesNetworkFunctionTemplate?>?
  networkFunctionTemplate,

  /// The network function type.
  /// Expected value is 'ContainerizedNetworkFunction'.
  required final pulumi.Input<String> networkFunctionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployParameters': ?deployParameters,
      'description': ?description,
      'networkFunctionTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcKubernetesNetworkFunctionTemplate,
            Map<String, dynamic>
          >(networkFunctionTemplate, (value) => value.toMap()),
      'networkFunctionType': networkFunctionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployParameters: pulumi.decodeOptionalInput(
        map['deployParameters'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkFunctionTemplate: pulumi.decodeOptionalObjectInput(
        map['networkFunctionTemplate'],
        AzureArcKubernetesNetworkFunctionTemplate.fromMap,
      ),
      networkFunctionType: pulumi.decodeInput(
        map['networkFunctionType'],
        pulumi.decodeString,
      ),
    );
  }
}
