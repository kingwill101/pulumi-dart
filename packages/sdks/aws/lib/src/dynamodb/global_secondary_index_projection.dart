// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalSecondaryIndexProjection({
  /// Specifies which additional attributes to include in the index.
  /// Only valid when `projectionType` is `INCLUDE`.`
  final pulumi.Input<List<String>?>? nonKeyAttributes,

  /// The set of attributes represented in the index.
  /// One of `ALL`, `INCLUDE`, or `KEYS_ONLY`.
  required final pulumi.Input<String> projectionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonKeyAttributes': ?nonKeyAttributes,
      'projectionType': projectionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonKeyAttributes: pulumi.decodeOptionalInput(
        map['nonKeyAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectionType: pulumi.decodeInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
    );
  }
}
