// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of PartitionedPrefix
class const PartitionedPrefixResponse({
  /// Specifies the partition date source for the partitioned prefix. PartitionDateSource can be EventTime or DeliveryTime.
  final pulumi.Input<String?>? partitionDateSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionDateSource': ?partitionDateSource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionDateSource: pulumi.decodeOptionalInput(
        map['partitionDateSource'],
        pulumi.decodeString,
      ),
    );
  }
}
