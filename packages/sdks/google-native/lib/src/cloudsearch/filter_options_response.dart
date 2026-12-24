// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_response.dart';

/// Filter options to be applied on query.
class const FilterOptionsResponse({
  /// Generic filter to restrict the search, such as `lang:en`, `site:xyz`.
  required final pulumi.Input<FilterResponse> filter,

  /// If object_type is set, only objects of that type are returned. This should correspond to the name of the object that was registered within the definition of schema. The maximum length is 256 characters.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          pulumi.Input.mapInputValue<FilterResponse, Map<String, dynamic>>(
            filter,
            (value) => value.toMap(),
          ),
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeObjectInput(map['filter'], FilterResponse.fromMap),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
