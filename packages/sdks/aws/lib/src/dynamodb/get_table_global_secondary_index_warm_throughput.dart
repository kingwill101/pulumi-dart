// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableGlobalSecondaryIndexWarmThroughput({
  required final pulumi.Input<int> readUnitsPerSecond,
  required final pulumi.Input<int> writeUnitsPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readUnitsPerSecond': readUnitsPerSecond,
      'writeUnitsPerSecond': writeUnitsPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readUnitsPerSecond: pulumi.decodeInput(
        map['readUnitsPerSecond'],
        pulumi.decodeInt,
      ),
      writeUnitsPerSecond: pulumi.decodeInput(
        map['writeUnitsPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
