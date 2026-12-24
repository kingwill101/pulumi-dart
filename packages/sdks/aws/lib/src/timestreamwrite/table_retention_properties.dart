// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableRetentionProperties({
  /// Duration for which data must be stored in the magnetic store. Minimum value of 1. Maximum value of 73000.
  required final pulumi.Input<int> magneticStoreRetentionPeriodInDays,

  /// Duration for which data must be stored in the memory store. Minimum value of 1. Maximum value of 8766.
  required final pulumi.Input<int> memoryStoreRetentionPeriodInHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'magneticStoreRetentionPeriodInDays': magneticStoreRetentionPeriodInDays,
      'memoryStoreRetentionPeriodInHours': memoryStoreRetentionPeriodInHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      magneticStoreRetentionPeriodInDays: pulumi.decodeInput(
        map['magneticStoreRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      memoryStoreRetentionPeriodInHours: pulumi.decodeInput(
        map['memoryStoreRetentionPeriodInHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
