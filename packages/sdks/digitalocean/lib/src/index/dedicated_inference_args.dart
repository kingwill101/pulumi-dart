// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_inference_model_deployment.dart';

/// {@template pulumi_index_dedicated_inference_dedicated_inference_args_doc}
/// The set of arguments for DedicatedInference.
/// {@endtemplate}
/// {@macro pulumi_index_dedicated_inference_dedicated_inference_args_doc}
class const DedicatedInferenceArgs({
  /// Whether to enable a public HTTPS endpoint for the dedicated inference endpoint. Defaults to `false`. This field is immutable after creation and changing it forces a new resource.
  final pulumi.Input<bool?>? enablePublicEndpoint,

  /// A HuggingFace token for accessing gated models. This value is stored in the Terraform state. Conflicts with `huggingFaceTokenWo`.
  final pulumi.Input<String?>? huggingFaceToken,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// A HuggingFace token for accessing gated models, as a write-only argument. It is never stored in the Terraform state. It is still recorded in plan files as part of the configuration snapshot, so treat plan files as sensitive. Requires Terraform 1.11 or later and must be used with `huggingFaceTokenWoVersion`. Conflicts with `huggingFaceToken`.
  final pulumi.Input<String?>? huggingFaceTokenWo,

  /// An integer version of `huggingFaceTokenWo`. Terraform cannot detect changes to write-only values, so change this value to update the token.
  final pulumi.Input<int?>? huggingFaceTokenWoVersion,

  /// The list of model deployments to run on the dedicated inference endpoint. Each `modelDeployments` block supports:
  required final pulumi.Input<List<DedicatedInferenceModelDeployment>>
  modelDeployments,

  /// A human-readable name for the dedicated inference endpoint.
  final pulumi.Input<String?>? name,

  /// The region slug where the dedicated inference endpoint will be deployed. Changing this forces a new resource.
  required final pulumi.Input<String> region,

  /// The UUID of the VPC to deploy the dedicated inference endpoint into. Changing this forces a new resource.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePublicEndpoint': ?enablePublicEndpoint,
      'huggingFaceToken': ?huggingFaceToken,
      'huggingFaceTokenWo': ?huggingFaceTokenWo,
      'huggingFaceTokenWoVersion': ?huggingFaceTokenWoVersion,
      'modelDeployments':
          pulumi.Input.mapInputValue<
            List<DedicatedInferenceModelDeployment>,
            List<Map<String, dynamic>>
          >(
            modelDeployments,
            (value) =>
                pulumi.Input.encodeList<
                  DedicatedInferenceModelDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': region,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePublicEndpoint: pulumi.decodeOptionalInput(
        map['enablePublicEndpoint'],
        pulumi.decodeBool,
      ),
      huggingFaceToken: pulumi.decodeOptionalInput(
        map['huggingFaceToken'],
        pulumi.decodeString,
      ),
      huggingFaceTokenWo: pulumi.decodeOptionalInput(
        map['huggingFaceTokenWo'],
        pulumi.decodeString,
      ),
      huggingFaceTokenWoVersion: pulumi.decodeOptionalInput(
        map['huggingFaceTokenWoVersion'],
        pulumi.decodeInt,
      ),
      modelDeployments: pulumi.decodeInput(
        map['modelDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          DedicatedInferenceModelDeployment.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
