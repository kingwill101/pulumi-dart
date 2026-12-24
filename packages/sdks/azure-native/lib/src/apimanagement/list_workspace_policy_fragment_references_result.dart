// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_collection_response_value.dart';

/// Result data returned by listWorkspacePolicyFragmentReferences.
class const ListWorkspacePolicyFragmentReferencesResult({
  /// Total record count number.
  final double? count,

  /// Next page link if any.
  final String? nextLink,

  /// A collection of resources.
  final List<ResourceCollectionResponseValue>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceCollectionResponseValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptional(map['count'], pulumi.decodeNumber),
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceCollectionResponseValue.fromMap,
        ),
      ),
    );
  }
}
