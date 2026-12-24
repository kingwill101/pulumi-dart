// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableRetentionProperty({
  /// Duration in days in which the data must be stored in magnetic store.
  required final pulumi.Input<int> magneticStoreRetentionPeriodInDays,

  /// Duration in hours in which the data must be stored in memory store.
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
