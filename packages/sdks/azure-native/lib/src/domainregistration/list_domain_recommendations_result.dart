// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'name_identifier_response.dart';

/// Result data returned by listDomainRecommendations.
class const ListDomainRecommendationsResult({
  /// Link to next page of resources.
  final String? nextLink,

  /// Collection of resources.
  final List<NameIdentifierResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NameIdentifierResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, NameIdentifierResponse.fromMap),
      ),
    );
  }
}
