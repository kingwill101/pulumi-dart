// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'search_parameter_response.dart';

/// Contains the configuration for FHIR search.
class const SearchConfigResponse({
  /// A list of search parameters in this FHIR store that are used to configure this FHIR store.
  required final pulumi.Input<List<SearchParameterResponse>> searchParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchParameters':
          pulumi.Input.mapInputValue<
            List<SearchParameterResponse>,
            List<Map<String, dynamic>>
          >(
            searchParameters,
            (value) =>
                pulumi.Input.encodeList<
                  SearchParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchParameters: pulumi.decodeInput(
        map['searchParameters'],
        (value) =>
            pulumi.decodeObjectList(value, SearchParameterResponse.fromMap),
      ),
    );
  }
}
