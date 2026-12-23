// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_inference_tokens_inference_token.dart';

/// Result data returned by getInferenceTokens.
class GetInferenceTokensResult {
  final List<GetInferenceTokensInferenceToken>? inferenceTokens;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector;

  /// Creates a new [GetInferenceTokensResult].
  /// [inferenceTokens] Optional.
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  const GetInferenceTokensResult({
    this.inferenceTokens,
    this.withSelector,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceTokens': ?(() { final guardedValue = inferenceTokens; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetInferenceTokensInferenceToken, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'withSelector': ?withSelector,
    };
  }

  factory GetInferenceTokensResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokensResult(
      inferenceTokens: (() { final guardedValue = map['inferenceTokens']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetInferenceTokensInferenceToken>(guardedValue, (value) => GetInferenceTokensInferenceToken.fromMap((value as Map).cast<String, dynamic>())); })(),
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
