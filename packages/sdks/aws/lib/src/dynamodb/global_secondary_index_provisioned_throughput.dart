// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalSecondaryIndexProvisionedThroughput({
  /// Number of read capacity units for this index.
  final pulumi.Input<int?>? readCapacityUnits,

  /// Number of write capacity units for this index.
  final pulumi.Input<int?>? writeCapacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readCapacityUnits': ?readCapacityUnits,
      'writeCapacityUnits': ?writeCapacityUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readCapacityUnits: pulumi.decodeOptionalInput(
        map['readCapacityUnits'],
        pulumi.decodeInt,
      ),
      writeCapacityUnits: pulumi.decodeOptionalInput(
        map['writeCapacityUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
