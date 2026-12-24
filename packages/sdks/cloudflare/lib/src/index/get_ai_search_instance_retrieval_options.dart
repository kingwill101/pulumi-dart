// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_retrieval_options_boost_by.dart';

class const GetAiSearchInstanceRetrievalOptions({
  /// Metadata fields to boost search results by. Each entry specifies a metadata field and an optional direction. Direction defaults to 'asc' for numeric/datetime fields and 'exists' for text/boolean fields. Fields must match 'timestamp' or a defined custom*metadata field.
  required final pulumi.Input<List<GetAiSearchInstanceRetrievalOptionsBoostBy>>
  boostBies,

  /// Controls which documents become candidates for BM25 scoring. 'and' restricts candidates to documents containing all query terms; 'or' includes any document containing at least one term and ranks results according to BM25 relevance. When omitted on an update, the existing stored value stays unchanged; when never set, search falls back to 'and'.
  /// Available values: "and", "or".
  required final pulumi.Input<String> keywordMatchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostBies':
          pulumi.Input.mapInputValue<
            List<GetAiSearchInstanceRetrievalOptionsBoostBy>,
            List<Map<String, dynamic>>
          >(
            boostBies,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiSearchInstanceRetrievalOptionsBoostBy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keywordMatchMode': keywordMatchMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostBies: pulumi.decodeInput(
        map['boostBies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSearchInstanceRetrievalOptionsBoostBy.fromMap,
        ),
      ),
      keywordMatchMode: pulumi.decodeInput(
        map['keywordMatchMode'],
        pulumi.decodeString,
      ),
    );
  }
}
