// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_document_metadata_configuration_update_relevance.dart';
import 'index_document_metadata_configuration_update_search.dart';

class const IndexDocumentMetadataConfigurationUpdate({
  /// Name of the index field. Minimum length of 1. Maximum length of 30.
  required final pulumi.Input<String> name,

  /// Block that provides manual tuning parameters to determine how the field affects the search results. Detailed below
  final pulumi.Input<IndexDocumentMetadataConfigurationUpdateRelevance?>?
  relevance,

  /// Block that provides information about how the field is used during a search. Detailed below
  final pulumi.Input<IndexDocumentMetadataConfigurationUpdateSearch?>? search,

  /// Data type of the index field. Valid values are `STRING_VALUE`, `STRING_LIST_VALUE`, `LONG_VALUE`, `DATE_VALUE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'relevance':
          ?pulumi.Input.mapOptionalInputValue<
            IndexDocumentMetadataConfigurationUpdateRelevance,
            Map<String, dynamic>
          >(relevance, (value) => value.toMap()),
      'search':
          ?pulumi.Input.mapOptionalInputValue<
            IndexDocumentMetadataConfigurationUpdateSearch,
            Map<String, dynamic>
          >(search, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      relevance: pulumi.decodeOptionalObjectInput(
        map['relevance'],
        IndexDocumentMetadataConfigurationUpdateRelevance.fromMap,
      ),
      search: pulumi.decodeOptionalObjectInput(
        map['search'],
        IndexDocumentMetadataConfigurationUpdateSearch.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
