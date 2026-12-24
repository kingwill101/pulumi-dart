// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listComputeKeys.
class const ListComputeKeysResult({
  /// The type of compute
  final String? computeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'computeType': ?computeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeType: pulumi.decodeOptional(
        map['computeType'],
        pulumi.decodeString,
      ),
    );
  }
}
