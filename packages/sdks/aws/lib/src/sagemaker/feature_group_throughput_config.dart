// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureGroupThroughputConfig({
  final pulumi.Input<int?>? provisionedReadCapacityUnits,
  final pulumi.Input<int?>? provisionedWriteCapacityUnits,
  final pulumi.Input<String?>? throughputMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisionedReadCapacityUnits': ?provisionedReadCapacityUnits,
      'provisionedWriteCapacityUnits': ?provisionedWriteCapacityUnits,
      'throughputMode': ?throughputMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisionedReadCapacityUnits: pulumi.decodeOptionalInput(
        map['provisionedReadCapacityUnits'],
        pulumi.decodeInt,
      ),
      provisionedWriteCapacityUnits: pulumi.decodeOptionalInput(
        map['provisionedWriteCapacityUnits'],
        pulumi.decodeInt,
      ),
      throughputMode: pulumi.decodeOptionalInput(
        map['throughputMode'],
        pulumi.decodeString,
      ),
    );
  }
}
