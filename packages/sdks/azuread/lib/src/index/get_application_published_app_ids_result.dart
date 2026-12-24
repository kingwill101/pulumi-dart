// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApplicationPublishedAppIds.
class const GetApplicationPublishedAppIdsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A map of application names to application IDs.
  final Map<String, String>? result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'result': ?result};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      result: pulumi.decodeOptional(
        map['result'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
