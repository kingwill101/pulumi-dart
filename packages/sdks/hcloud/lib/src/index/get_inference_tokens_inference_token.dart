// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_tokens_inference_token_cost_cap.dart';

class const GetInferenceTokensInferenceToken({
  /// Monthly cost cap of the Inference Token.
  required final pulumi.Input<GetInferenceTokensInferenceTokenCostCap> costCap,

  /// ID of the Inference Token.
  required final pulumi.Input<int> id,

  /// Name of the Inference Token Type.
  required final pulumi.Input<String> inferenceTokenType,

  /// Prefix of the Inference Token key.
  required final pulumi.Input<String> keyPrefix,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Inference Token.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap':
          pulumi.Input.mapInputValue<
            GetInferenceTokensInferenceTokenCostCap,
            Map<String, dynamic>
          >(costCap, (value) => value.toMap()),
      'id': id,
      'inferenceTokenType': inferenceTokenType,
      'keyPrefix': keyPrefix,
      'labels': labels,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCap: pulumi.decodeObjectInput(
        map['costCap'],
        GetInferenceTokensInferenceTokenCostCap.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      inferenceTokenType: pulumi.decodeInput(
        map['inferenceTokenType'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeInput(map['keyPrefix'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
