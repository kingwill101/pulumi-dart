// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_token_cost_cap.dart';

/// {@template pulumi_index_inference_token_inference_token_args_doc}
/// The set of arguments for InferenceToken.
/// {@endtemplate}
/// {@macro pulumi_index_inference_token_inference_token_args_doc}
class const InferenceTokenArgs({
  /// Monthly cost cap of the Inference Token.
  final pulumi.Input<InferenceTokenCostCap?>? costCap,

  /// Name of the Inference Token Type.
  required final pulumi.Input<String> inferenceTokenType,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Inference Token.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceTokenCostCap,
            Map<String, dynamic>
          >(costCap, (value) => value.toMap()),
      'inferenceTokenType': inferenceTokenType,
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCap: pulumi.decodeOptionalObjectInput(
        map['costCap'],
        InferenceTokenCostCap.fromMap,
      ),
      inferenceTokenType: pulumi.decodeInput(
        map['inferenceTokenType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
