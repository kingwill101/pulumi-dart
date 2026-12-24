// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_token_cost_cap.dart';

/// Input properties used for looking up and filtering InferenceToken resources.
class const InferenceTokenState({
  /// Monthly cost cap of the Inference Token.
  final pulumi.Input<InferenceTokenCostCap?>? costCap,

  /// Name of the Inference Token Type.
  final pulumi.Input<String?>? inferenceTokenType,

  /// Key of the Inference Token.
  final pulumi.Input<String?>? key,

  /// Prefix of the Inference Token key.
  final pulumi.Input<String?>? keyPrefix,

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
      'inferenceTokenType': ?inferenceTokenType,
      'key': ?key,
      'keyPrefix': ?keyPrefix,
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
      inferenceTokenType: pulumi.decodeOptionalInput(
        map['inferenceTokenType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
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
