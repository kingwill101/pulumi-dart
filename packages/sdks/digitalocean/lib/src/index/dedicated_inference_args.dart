// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'dedicated_inference_model_deployment.dart';

/// {@template pulumi_index_dedicated_inference_dedicated_inference_args_doc}
/// The set of arguments for DedicatedInference.
/// {@endtemplate}
/// {@macro pulumi_index_dedicated_inference_dedicated_inference_args_doc}
class DedicatedInferenceArgs {
  /// Whether to enable a public HTTPS endpoint for the dedicated inference endpoint. Defaults to `false`. This field is immutable after creation and changing it forces a new resource.
  final pulumi.Input<bool?>? enablePublicEndpoint;
  /// A HuggingFace token for accessing gated models. This value is stored in the Terraform state. Conflicts with `huggingFaceTokenWo`.
  final pulumi.Input<String?>? huggingFaceToken;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// A HuggingFace token for accessing gated models, as a write-only argument. It is never stored in the Terraform state. It is still recorded in plan files as part of the configuration snapshot, so treat plan files as sensitive. Requires Terraform 1.11 or later and must be used with `huggingFaceTokenWoVersion`. Conflicts with `huggingFaceToken`.
  final pulumi.Input<String?>? huggingFaceTokenWo;
  /// An integer version of `huggingFaceTokenWo`. Terraform cannot detect changes to write-only values, so change this value to update the token.
  final pulumi.Input<int?>? huggingFaceTokenWoVersion;
  /// The list of model deployments to run on the dedicated inference endpoint. Each `modelDeployments` block supports:
  final pulumi.Input<List<DedicatedInferenceModelDeployment>> modelDeployments;
  /// A human-readable name for the dedicated inference endpoint.
  final pulumi.Input<String?>? name;
  /// The region slug where the dedicated inference endpoint will be deployed. Changing this forces a new resource.
  final pulumi.Input<String> region;
  /// The UUID of the VPC to deploy the dedicated inference endpoint into. Changing this forces a new resource.
  final pulumi.Input<String?>? vpcUuid;

  /// Creates a new [DedicatedInferenceArgs].
  /// [enablePublicEndpoint] Whether to enable a public HTTPS endpoint for the dedicated inference endpoint. Defaults to `false`. This field is immutable after creation and changing it forces a new resource.
  /// [huggingFaceToken] A HuggingFace token for accessing gated models. This value is stored in the Terraform state. Conflicts with `huggingFaceTokenWo`.
  /// [huggingFaceTokenWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [huggingFaceTokenWoVersion] An integer version of `huggingFaceTokenWo`. Terraform cannot detect changes to write-only values, so change this value to update the token.
  /// [modelDeployments] The list of model deployments to run on the dedicated inference endpoint. Each `modelDeployments` block supports:
  /// [name] A human-readable name for the dedicated inference endpoint.
  /// [region] The region slug where the dedicated inference endpoint will be deployed. Changing this forces a new resource.
  /// [vpcUuid] The UUID of the VPC to deploy the dedicated inference endpoint into. Changing this forces a new resource.
  const DedicatedInferenceArgs({
    this.enablePublicEndpoint,
    this.huggingFaceToken,
    this.huggingFaceTokenWo,
    this.huggingFaceTokenWoVersion,
    required this.modelDeployments,
    this.name,
    required this.region,
    this.vpcUuid,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePublicEndpoint': ?enablePublicEndpoint,
      'huggingFaceToken': ?huggingFaceToken,
      'huggingFaceTokenWo': ?huggingFaceTokenWo,
      'huggingFaceTokenWoVersion': ?huggingFaceTokenWoVersion,
      'modelDeployments': pulumi.Input.mapInputValue<List<DedicatedInferenceModelDeployment>, List<Map<String, dynamic>>>(modelDeployments, (value) => pulumi.Input.encodeList<DedicatedInferenceModelDeployment, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
      'region': region,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory DedicatedInferenceArgs.fromMap(Map<String, dynamic> map) {
    return DedicatedInferenceArgs(
      enablePublicEndpoint: (() { final guardedValue = map['enablePublicEndpoint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      huggingFaceToken: (() { final guardedValue = map['huggingFaceToken']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      huggingFaceTokenWo: (() { final guardedValue = map['huggingFaceTokenWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      huggingFaceTokenWoVersion: (() { final guardedValue = map['huggingFaceTokenWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      modelDeployments: pulumi.Input.fromValue(pulumi.Input.decodeList<DedicatedInferenceModelDeployment>(map['modelDeployments']!, (value) => DedicatedInferenceModelDeployment.fromMap((value as Map).cast<String, dynamic>()))),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: pulumi.Input.fromValue(map['region'] as String),
      vpcUuid: (() { final guardedValue = map['vpcUuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
