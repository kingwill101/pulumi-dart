// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_inference_token_types_inference_token_type.dart';

/// Result data returned by getInferenceTokenTypes.
class GetInferenceTokenTypesResult {
  final List<GetInferenceTokenTypesInferenceTokenType>? inferenceTokenTypes;

  /// Creates a new [GetInferenceTokenTypesResult].
  /// [inferenceTokenTypes] Optional.
  const GetInferenceTokenTypesResult({
    this.inferenceTokenTypes,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceTokenTypes': ?(() { final guardedValue = inferenceTokenTypes; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetInferenceTokenTypesInferenceTokenType, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
    };
  }

  factory GetInferenceTokenTypesResult.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenTypesResult(
      inferenceTokenTypes: (() { final guardedValue = map['inferenceTokenTypes']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetInferenceTokenTypesInferenceTokenType>(guardedValue, (value) => GetInferenceTokenTypesInferenceTokenType.fromMap((value as Map).cast<String, dynamic>())); })(),
    );
  }
}
