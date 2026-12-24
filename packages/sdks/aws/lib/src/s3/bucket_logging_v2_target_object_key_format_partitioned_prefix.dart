// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLoggingV2TargetObjectKeyFormatPartitionedPrefix({
  /// Partition date source for the partitioned prefix. Valid values: `EventTime`, `DeliveryTime`.
  required final pulumi.Input<String> partitionDateSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionDateSource': partitionDateSource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionDateSource: pulumi.decodeInput(
        map['partitionDateSource'],
        pulumi.decodeString,
      ),
    );
  }
}
