// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_token_cost_cap.dart';

/// Result data returned by getInferenceToken.
class const GetInferenceTokenResult({
  /// Monthly cost cap of the Inference Token.
  final GetInferenceTokenCostCap? costCap,

  /// ID of the Inference Token.
  final int? id,

  /// Name of the Inference Token Type.
  final String? inferenceTokenType,

  /// Prefix of the Inference Token key.
  final String? keyPrefix,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Inference Token.
  final String? name,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap': ?costCap?.toMap(),
      'id': ?id,
      'inferenceTokenType': ?inferenceTokenType,
      'keyPrefix': ?keyPrefix,
      'labels': ?labels,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCap: pulumi.decodeNullableObject(
        map['costCap'],
        GetInferenceTokenCostCap.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      inferenceTokenType: pulumi.decodeOptional(
        map['inferenceTokenType'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeOptional(map['keyPrefix'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
