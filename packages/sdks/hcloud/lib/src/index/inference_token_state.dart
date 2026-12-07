// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'inference_token_cost_cap.dart';

/// Input properties used for looking up and filtering InferenceToken resources.
class InferenceTokenState {
  /// Monthly cost cap of the Inference Token.
  final pulumi.Input<InferenceTokenCostCap?>? costCap;
  /// Name of the Inference Token Type.
  final pulumi.Input<String?>? inferenceTokenType;
  /// Key of the Inference Token.
  final pulumi.Input<String?>? key;
  /// Prefix of the Inference Token key.
  final pulumi.Input<String?>? keyPrefix;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels;
  /// Name of the Inference Token.
  final pulumi.Input<String?>? name;

  /// Creates a new [InferenceTokenState].
  /// [costCap] Monthly cost cap of the Inference Token.
  /// [inferenceTokenType] Name of the Inference Token Type.
  /// [key] Key of the Inference Token.
  /// [keyPrefix] Prefix of the Inference Token key.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Inference Token.
  const InferenceTokenState({
    this.costCap,
    this.inferenceTokenType,
    this.key,
    this.keyPrefix,
    this.labels,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCap': ?pulumi.Input.mapOptionalInputValue<InferenceTokenCostCap, Map<String, dynamic>>(costCap, (value) => value.toMap()),
      'inferenceTokenType': ?inferenceTokenType,
      'key': ?key,
      'keyPrefix': ?keyPrefix,
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory InferenceTokenState.fromMap(Map<String, dynamic> map) {
    return InferenceTokenState(
      costCap: (() { final guardedValue = map['costCap']; if (guardedValue == null) return null; return pulumi.Input.fromValue(InferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      inferenceTokenType: (() { final guardedValue = map['inferenceTokenType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      key: (() { final guardedValue = map['key']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      keyPrefix: (() { final guardedValue = map['keyPrefix']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
