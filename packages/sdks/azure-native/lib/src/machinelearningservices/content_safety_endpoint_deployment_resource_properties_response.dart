// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cognitive_services_sku_response.dart';
import 'endpoint_deployment_model_response.dart';

class const ContentSafetyEndpointDeploymentResourcePropertiesResponse({
  /// The failure reason if the creation failed.
  final pulumi.Input<String?>? failureReason,

  /// Model used for the endpoint deployment.
  required final pulumi.Input<EndpointDeploymentModelResponse> model,

  /// Read-only provision state status property.
  required final pulumi.Input<String> provisioningState,

  /// The name of RAI policy.
  final pulumi.Input<String?>? raiPolicyName,
  final pulumi.Input<CognitiveServicesSkuResponse?>? sku,

  /// Kind of the deployment.
  /// Expected value is 'Azure.ContentSafety'.
  required final pulumi.Input<String> type,

  /// Deployment model version upgrade option.
  final pulumi.Input<String?>? versionUpgradeOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'model':
          pulumi.Input.mapInputValue<
            EndpointDeploymentModelResponse,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'raiPolicyName': ?raiPolicyName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            CognitiveServicesSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'type': type,
      'versionUpgradeOption': ?versionUpgradeOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeObjectInput(
        map['model'],
        EndpointDeploymentModelResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        CognitiveServicesSkuResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      versionUpgradeOption: pulumi.decodeOptionalInput(
        map['versionUpgradeOption'],
        pulumi.decodeString,
      ),
    );
  }
}
