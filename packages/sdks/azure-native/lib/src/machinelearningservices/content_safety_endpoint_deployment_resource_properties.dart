// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cognitive_services_sku.dart';
import 'endpoint_deployment_model.dart';

class const ContentSafetyEndpointDeploymentResourceProperties({
  /// The failure reason if the creation failed.
  final pulumi.Input<String?>? failureReason,

  /// Model used for the endpoint deployment.
  required final pulumi.Input<EndpointDeploymentModel> model,

  /// The name of RAI policy.
  final pulumi.Input<String?>? raiPolicyName,
  final pulumi.Input<CognitiveServicesSku?>? sku,

  /// Kind of the deployment.
  /// Expected value is 'Azure.ContentSafety'.
  required final pulumi.Input<String> type,

  /// Deployment model version upgrade option.
  final pulumi.Input<dynamic>? versionUpgradeOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'model':
          pulumi.Input.mapInputValue<
            EndpointDeploymentModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'raiPolicyName': ?raiPolicyName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            CognitiveServicesSku,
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
        EndpointDeploymentModel.fromMap,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        CognitiveServicesSku.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      versionUpgradeOption: pulumi.decodeOptionalInput(
        map['versionUpgradeOption'],
        (value) => value,
      ),
    );
  }
}
