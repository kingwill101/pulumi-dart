// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexDocumentMetadataConfigurationUpdateSearch({
  /// Whether the field is returned in the query response. The default is `true`.
  required final pulumi.Input<bool> displayable,

  /// Whether the field can be used to create search facets, a count of results for each value in the field. The default is `false`.
  required final pulumi.Input<bool> facetable,

  /// Whether the field is used in the search. If the Searchable field is true, you can use relevance tuning to manually tune how Amazon Kendra weights the field in the search. The default is `true` for `string` fields and `false` for `number` and `date` fields.
  required final pulumi.Input<bool> searchable,

  /// Whether the field can be used to sort the results of a query. If you specify sorting on a field that does not have Sortable set to true, Amazon Kendra returns an exception. The default is `false`.
  required final pulumi.Input<bool> sortable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayable': displayable,
      'facetable': facetable,
      'searchable': searchable,
      'sortable': sortable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayable: pulumi.decodeInput(map['displayable'], pulumi.decodeBool),
      facetable: pulumi.decodeInput(map['facetable'], pulumi.decodeBool),
      searchable: pulumi.decodeInput(map['searchable'], pulumi.decodeBool),
      sortable: pulumi.decodeInput(map['sortable'], pulumi.decodeBool),
    );
  }
}
