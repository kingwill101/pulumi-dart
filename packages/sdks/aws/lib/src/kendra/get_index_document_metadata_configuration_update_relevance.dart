// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexDocumentMetadataConfigurationUpdateRelevance({
  /// Time period that the boost applies to. For more information, refer to [Duration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Relevance.html#Kendra-Type-Relevance-Duration).
  required final pulumi.Input<String> duration,

  /// How "fresh" a document is. For more information, refer to [Freshness](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Relevance.html#Kendra-Type-Relevance-Freshness).
  required final pulumi.Input<bool> freshness,

  /// Relative importance of the field in the search. Larger numbers provide more of a boost than smaller numbers. Minimum value of 1. Maximum value of 10.
  required final pulumi.Input<int> importance,

  /// How values should be interpreted. For more information, refer to [RankOrder](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Relevance.html#Kendra-Type-Relevance-RankOrder).
  required final pulumi.Input<String> rankOrder,

  /// List of values that should be given a different boost when they appear in the result list. For more information, refer to [ValueImportanceMap](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Relevance.html#Kendra-Type-Relevance-ValueImportanceMap).
  required final pulumi.Input<Map<String, int>> valuesImportanceMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'freshness': freshness,
      'importance': importance,
      'rankOrder': rankOrder,
      'valuesImportanceMap': valuesImportanceMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      freshness: pulumi.decodeInput(map['freshness'], pulumi.decodeBool),
      importance: pulumi.decodeInput(map['importance'], pulumi.decodeInt),
      rankOrder: pulumi.decodeInput(map['rankOrder'], pulumi.decodeString),
      valuesImportanceMap: pulumi.decodeInput(
        map['valuesImportanceMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
    );
  }
}
