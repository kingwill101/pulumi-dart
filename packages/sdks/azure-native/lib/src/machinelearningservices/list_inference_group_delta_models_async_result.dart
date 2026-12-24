// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listInferenceGroupDeltaModelsAsync.
class const ListInferenceGroupDeltaModelsAsyncResult({
  /// The link to the next page of String objects. If null, there are no additional pages.
  final String? nextLink,

  /// An array of objects of type String.
  final List<String>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
