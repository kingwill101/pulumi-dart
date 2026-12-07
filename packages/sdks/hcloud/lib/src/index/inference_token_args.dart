// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'inference_token_cost_cap.dart';

/// {@template pulumi_index_inference_token_inference_token_args_doc}
/// The set of arguments for InferenceToken.
/// {@endtemplate}
/// {@macro pulumi_index_inference_token_inference_token_args_doc}
class InferenceTokenArgs {
  /// Monthly cost cap of the Inference Token.
  final pulumi.Input<InferenceTokenCostCap?>? costCap;
  /// Name of the Inference Token Type.
  final pulumi.Input<String> inferenceTokenType;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels;
  /// Name of the Inference Token.
  final pulumi.Input<String?>? name;

  /// Creates a new [InferenceTokenArgs].
  /// [costCap] Monthly cost cap of the Inference Token.
  /// [inferenceTokenType] Name of the Inference Token Type.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Inference Token.
  const InferenceTokenArgs({
    this.costCap,
    required this.inferenceTokenType,
    this.labels,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap': ?pulumi.Input.mapOptionalInputValue<InferenceTokenCostCap, Map<String, dynamic>>(costCap, (value) => value.toMap()),
      'inferenceTokenType': inferenceTokenType,
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory InferenceTokenArgs.fromMap(Map<String, dynamic> map) {
    return InferenceTokenArgs(
      costCap: (() { final guardedValue = map['costCap']; if (guardedValue == null) return null; return pulumi.Input.fromValue(InferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      inferenceTokenType: pulumi.Input.fromValue(map['inferenceTokenType'] as String),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
