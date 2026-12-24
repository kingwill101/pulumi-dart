// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableCapacitySpecification({
  /// Throughput capacity specified for read operations defined in read capacity units (RCUs).
  final pulumi.Input<int?>? readCapacityUnits,

  /// Read/write throughput capacity mode for a table. Valid values: `PAY_PER_REQUEST`, `PROVISIONED`. The default value is `PAY_PER_REQUEST`.
  final pulumi.Input<String?>? throughputMode,

  /// Throughput capacity specified for write operations defined in write capacity units (WCUs).
  final pulumi.Input<int?>? writeCapacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readCapacityUnits': ?readCapacityUnits,
      'throughputMode': ?throughputMode,
      'writeCapacityUnits': ?writeCapacityUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readCapacityUnits: pulumi.decodeOptionalInput(
        map['readCapacityUnits'],
        pulumi.decodeInt,
      ),
      throughputMode: pulumi.decodeOptionalInput(
        map['throughputMode'],
        pulumi.decodeString,
      ),
      writeCapacityUnits: pulumi.decodeOptionalInput(
        map['writeCapacityUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
