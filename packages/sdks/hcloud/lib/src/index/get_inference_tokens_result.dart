// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_tokens_inference_token.dart';

/// Result data returned by getInferenceTokens.
class const GetInferenceTokensResult({
  final List<GetInferenceTokensInferenceToken>? inferenceTokens,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceTokens': ?switch (inferenceTokens) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInferenceTokensInferenceToken,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceTokens: pulumi.decodeOptional(
        map['inferenceTokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInferenceTokensInferenceToken.fromMap,
        ),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
