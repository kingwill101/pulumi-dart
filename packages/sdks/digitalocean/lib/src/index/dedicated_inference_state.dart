// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_inference_model_deployment.dart';

/// Input properties used for looking up and filtering DedicatedInference resources.
class const DedicatedInferenceState({
  /// The date and time when the dedicated inference endpoint was created.
  final pulumi.Input<String?>? createdAt,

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
  final pulumi.Input<List<DedicatedInferenceModelDeployment>?>?
  modelDeployments,

  /// A human-readable name for the dedicated inference endpoint.
  final pulumi.Input<String?>? name,

  /// The fully-qualified domain name of the private endpoint.
  final pulumi.Input<String?>? privateEndpointFqdn,

  /// The fully-qualified domain name of the public endpoint, if enabled.
  final pulumi.Input<String?>? publicEndpointFqdn,

  /// The region slug where the dedicated inference endpoint will be deployed. Changing this forces a new resource.
  final pulumi.Input<String?>? region,

  /// The current status of the dedicated inference endpoint.
  final pulumi.Input<String?>? status,

  /// The date and time when the dedicated inference endpoint was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The UUID of the VPC to deploy the dedicated inference endpoint into. Changing this forces a new resource.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enablePublicEndpoint': ?enablePublicEndpoint,
      'huggingFaceToken': ?huggingFaceToken,
      'huggingFaceTokenWo': ?huggingFaceTokenWo,
      'huggingFaceTokenWoVersion': ?huggingFaceTokenWoVersion,
      'modelDeployments':
          ?pulumi.Input.mapOptionalInputValue<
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
      'privateEndpointFqdn': ?privateEndpointFqdn,
      'publicEndpointFqdn': ?publicEndpointFqdn,
      'region': ?region,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      modelDeployments: pulumi.decodeOptionalInput(
        map['modelDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          DedicatedInferenceModelDeployment.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpointFqdn: pulumi.decodeOptionalInput(
        map['privateEndpointFqdn'],
        pulumi.decodeString,
      ),
      publicEndpointFqdn: pulumi.decodeOptionalInput(
        map['publicEndpointFqdn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
