// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_index_document_metadata_configuration_update_relevance.dart';
import 'get_index_document_metadata_configuration_update_search.dart';

class const GetIndexDocumentMetadataConfigurationUpdate({
  /// Name of the index field. Minimum length of 1. Maximum length of 30.
  required final pulumi.Input<String> name,

  /// Block that provides manual tuning parameters to determine how the field affects the search results. Detailed below.
  required final pulumi.Input<
    List<GetIndexDocumentMetadataConfigurationUpdateRelevance>
  >
  relevances,

  /// Block that provides information about how the field is used during a search. Detailed below.
  required final pulumi.Input<
    List<GetIndexDocumentMetadataConfigurationUpdateSearch>
  >
  searches,

  /// Data type of the index field. Valid values are `STRING_VALUE`, `STRING_LIST_VALUE`, `LONG_VALUE`, `DATE_VALUE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'relevances':
          pulumi.Input.mapInputValue<
            List<GetIndexDocumentMetadataConfigurationUpdateRelevance>,
            List<Map<String, dynamic>>
          >(
            relevances,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexDocumentMetadataConfigurationUpdateRelevance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searches':
          pulumi.Input.mapInputValue<
            List<GetIndexDocumentMetadataConfigurationUpdateSearch>,
            List<Map<String, dynamic>>
          >(
            searches,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexDocumentMetadataConfigurationUpdateSearch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      relevances: pulumi.decodeInput(
        map['relevances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexDocumentMetadataConfigurationUpdateRelevance.fromMap,
        ),
      ),
      searches: pulumi.decodeInput(
        map['searches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexDocumentMetadataConfigurationUpdateSearch.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
