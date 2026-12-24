// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_kubernetes_network_function_template_response.dart';

/// Containerized network function network function definition version properties.
class const ContainerizedNetworkFunctionDefinitionVersionResponse({
  /// The deployment parameters of the network function definition version.
  final pulumi.Input<String?>? deployParameters,

  /// The network function definition version description.
  final pulumi.Input<String?>? description,

  /// Containerized network function template.
  final pulumi.Input<AzureArcKubernetesNetworkFunctionTemplateResponse?>?
  networkFunctionTemplate,

  /// The network function type.
  /// Expected value is 'ContainerizedNetworkFunction'.
  required final pulumi.Input<String> networkFunctionType,

  /// The provisioning state of the network function definition version resource.
  required final pulumi.Input<String> provisioningState,

  /// The network function definition version state.
  required final pulumi.Input<String> versionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployParameters': ?deployParameters,
      'description': ?description,
      'networkFunctionTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcKubernetesNetworkFunctionTemplateResponse,
            Map<String, dynamic>
          >(networkFunctionTemplate, (value) => value.toMap()),
      'networkFunctionType': networkFunctionType,
      'provisioningState': provisioningState,
      'versionState': versionState,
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
        AzureArcKubernetesNetworkFunctionTemplateResponse.fromMap,
      ),
      networkFunctionType: pulumi.decodeInput(
        map['networkFunctionType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      versionState: pulumi.decodeInput(
        map['versionState'],
        pulumi.decodeString,
      ),
    );
  }
}
