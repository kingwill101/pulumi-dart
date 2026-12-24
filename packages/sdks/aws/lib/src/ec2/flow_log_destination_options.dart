// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowLogDestinationOptions({
  /// File format for the flow log. Default value: `plain-text`. Valid values: `plain-text`, `parquet`.
  final pulumi.Input<String?>? fileFormat,

  /// Whether to use Hive-compatible prefixes for flow logs stored in Amazon S3. Default value: `false`.
  final pulumi.Input<bool?>? hiveCompatiblePartitions,

  /// Whether to partition the flow log per hour. This reduces the cost and response time for queries. Default value: `false`.
  final pulumi.Input<bool?>? perHourPartition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileFormat': ?fileFormat,
      'hiveCompatiblePartitions': ?hiveCompatiblePartitions,
      'perHourPartition': ?perHourPartition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        pulumi.decodeString,
      ),
      hiveCompatiblePartitions: pulumi.decodeOptionalInput(
        map['hiveCompatiblePartitions'],
        pulumi.decodeBool,
      ),
      perHourPartition: pulumi.decodeOptionalInput(
        map['perHourPartition'],
        pulumi.decodeBool,
      ),
    );
  }
}
