// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_inference_token_types_inference_token_type.dart';

/// Result data returned by getInferenceTokenTypes.
class const GetInferenceTokenTypesResult({
  final List<GetInferenceTokenTypesInferenceTokenType>? inferenceTokenTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceTokenTypes': ?switch (inferenceTokenTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInferenceTokenTypesInferenceTokenType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceTokenTypes: pulumi.decodeOptional(
        map['inferenceTokenTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInferenceTokenTypesInferenceTokenType.fromMap,
        ),
      ),
    );
  }
}
