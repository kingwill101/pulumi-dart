// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableGlobalSecondaryIndexWarmThroughput({
  /// Number of read operations a table or index can instantaneously support. For the base table, this value cannot be decreased. For a global secondary index, this value can be increased or decreased. Minimum value of `12000` (default).
  final pulumi.Input<int?>? readUnitsPerSecond,

  /// Number of write operations a table or index can instantaneously support. For the base table, this value cannot be decreased. For a global secondary index, this value can be increased or decreased. Minimum value of `4000` (default).
  final pulumi.Input<int?>? writeUnitsPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readUnitsPerSecond': ?readUnitsPerSecond,
      'writeUnitsPerSecond': ?writeUnitsPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readUnitsPerSecond: pulumi.decodeOptionalInput(
        map['readUnitsPerSecond'],
        pulumi.decodeInt,
      ),
      writeUnitsPerSecond: pulumi.decodeOptionalInput(
        map['writeUnitsPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
