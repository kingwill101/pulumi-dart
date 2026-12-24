// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identifier_response.dart';

/// Result data returned by listSiteIdentifiersAssignedToHostName.
class const ListSiteIdentifiersAssignedToHostNameResult({
  /// The link to the next page of items
  final String? nextLink,

  /// The Identifier items on this page
  final List<IdentifierResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IdentifierResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, IdentifierResponse.fromMap),
      ),
    );
  }
}
