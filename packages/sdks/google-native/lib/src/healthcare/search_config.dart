// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'search_parameter.dart';

/// Contains the configuration for FHIR search.
class const SearchConfig({
  /// A list of search parameters in this FHIR store that are used to configure this FHIR store.
  final pulumi.Input<List<SearchParameter>?>? searchParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<SearchParameter>,
            List<Map<String, dynamic>>
          >(
            searchParameters,
            (value) =>
                pulumi.Input.encodeList<SearchParameter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchParameters: pulumi.decodeOptionalInput(
        map['searchParameters'],
        (value) => pulumi.decodeObjectList(value, SearchParameter.fromMap),
      ),
    );
  }
}
