// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableLocalSecondaryIndex({
  /// Name of the index
  required final pulumi.Input<String> name,

  /// Only required with `INCLUDE` as a projection type; a list of attributes to project into the index. These do not need to be defined as attributes on the table.
  final pulumi.Input<List<String>?>? nonKeyAttributes,

  /// One of `ALL`, `INCLUDE` or `KEYS_ONLY` where `ALL` projects every attribute into the index, `KEYS_ONLY` projects  into the index only the table and index hashKey and sortKey attributes ,  `INCLUDE` projects into the index all of the attributes that are defined in `nonKeyAttributes` in addition to the attributes that that`KEYS_ONLY` project.
  required final pulumi.Input<String> projectionType,

  /// Name of the range key.
  required final pulumi.Input<String> rangeKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nonKeyAttributes': ?nonKeyAttributes,
      'projectionType': projectionType,
      'rangeKey': rangeKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonKeyAttributes: pulumi.decodeOptionalInput(
        map['nonKeyAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectionType: pulumi.decodeInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
      rangeKey: pulumi.decodeInput(map['rangeKey'], pulumi.decodeString),
    );
  }
}
