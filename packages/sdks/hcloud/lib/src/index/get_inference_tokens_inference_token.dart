// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_inference_tokens_inference_token_cost_cap.dart';

class GetInferenceTokensInferenceToken {
  /// Monthly cost cap of the Inference Token.
  final pulumi.Input<GetInferenceTokensInferenceTokenCostCap> costCap;
  /// ID of the Inference Token.
  final pulumi.Input<int> id;
  /// Name of the Inference Token Type.
  final pulumi.Input<String> inferenceTokenType;
  /// Prefix of the Inference Token key.
  final pulumi.Input<String> keyPrefix;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>> labels;
  /// Name of the Inference Token.
  final pulumi.Input<String> name;

  /// Creates a new [GetInferenceTokensInferenceToken].
  /// [costCap] Monthly cost cap of the Inference Token.
  /// [id] ID of the Inference Token.
  /// [inferenceTokenType] Name of the Inference Token Type.
  /// [keyPrefix] Prefix of the Inference Token key.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Inference Token.
  const GetInferenceTokensInferenceToken({
    required this.costCap,
    required this.id,
    required this.inferenceTokenType,
    required this.keyPrefix,
    required this.labels,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap': pulumi.Input.mapInputValue<GetInferenceTokensInferenceTokenCostCap, Map<String, dynamic>>(costCap, (value) => value.toMap()),
      'id': id,
      'inferenceTokenType': inferenceTokenType,
      'keyPrefix': keyPrefix,
      'labels': labels,
      'name': name,
    };
  }

  factory GetInferenceTokensInferenceToken.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokensInferenceToken(
      costCap: pulumi.Input.fromValue(GetInferenceTokensInferenceTokenCostCap.fromMap((map['costCap']! as Map).cast<String, dynamic>())),
      id: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['id'])),
      inferenceTokenType: pulumi.Input.fromValue(map['inferenceTokenType'] as String),
      keyPrefix: pulumi.Input.fromValue(map['keyPrefix'] as String),
      labels: pulumi.Input.fromValue((map['labels'] as Map).cast<String, String>()),
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
