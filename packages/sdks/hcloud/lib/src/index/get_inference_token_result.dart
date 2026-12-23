// ignore_for_file: unused_element, unnecessary_cast

import 'get_inference_token_cost_cap.dart';

/// Result data returned by getInferenceToken.
class GetInferenceTokenResult {
  /// Monthly cost cap of the Inference Token.
  final GetInferenceTokenCostCap? costCap;
  /// ID of the Inference Token.
  final int? id;
  /// Name of the Inference Token Type.
  final String? inferenceTokenType;
  /// Prefix of the Inference Token key.
  final String? keyPrefix;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels;
  /// Name of the Inference Token.
  final String? name;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector;

  /// Creates a new [GetInferenceTokenResult].
  /// [costCap] Monthly cost cap of the Inference Token.
  /// [id] ID of the Inference Token.
  /// [inferenceTokenType] Name of the Inference Token Type.
  /// [keyPrefix] Prefix of the Inference Token key.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Inference Token.
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  const GetInferenceTokenResult({
    this.costCap,
    this.id,
    this.inferenceTokenType,
    this.keyPrefix,
    this.labels,
    this.name,
    this.withSelector,
  });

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

  factory GetInferenceTokenResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenResult(
      costCap: (() { final guardedValue = map['costCap']; if (guardedValue == null) return null; return GetInferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      inferenceTokenType: (() { final guardedValue = map['inferenceTokenType']; if (guardedValue == null) return null; return guardedValue as String; })(),
      keyPrefix: (() { final guardedValue = map['keyPrefix']; if (guardedValue == null) return null; return guardedValue as String; })(),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
