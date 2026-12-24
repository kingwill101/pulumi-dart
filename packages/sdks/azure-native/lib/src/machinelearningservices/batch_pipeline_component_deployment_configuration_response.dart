// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'id_asset_reference_response.dart';

/// Properties for a Batch Pipeline Component Deployment.
class const BatchPipelineComponentDeploymentConfigurationResponse({
  /// The ARM id of the component to be run.
  final pulumi.Input<IdAssetReferenceResponse?>? componentId,

  /// The enumerated property types for batch deployments.
  /// Expected value is 'PipelineComponent'.
  required final pulumi.Input<String> deploymentConfigurationType,

  /// The description which will be applied to the job.
  final pulumi.Input<String?>? description,

  /// Run-time settings for the pipeline job.
  final pulumi.Input<Map<String, String>?>? settings,

  /// The tags which will be applied to the job.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId':
          ?pulumi.Input.mapOptionalInputValue<
            IdAssetReferenceResponse,
            Map<String, dynamic>
          >(componentId, (value) => value.toMap()),
      'deploymentConfigurationType': deploymentConfigurationType,
      'description': ?description,
      'settings': ?settings,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeOptionalObjectInput(
        map['componentId'],
        IdAssetReferenceResponse.fromMap,
      ),
      deploymentConfigurationType: pulumi.decodeInput(
        map['deploymentConfigurationType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
