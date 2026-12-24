// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partitioned_prefix_response.dart';

/// Definition of TargetObjectKeyFormat
class const TargetObjectKeyFormatResponse({
  /// Amazon S3 keys for log objects are partitioned in the following format:  ``[DestinationPrefix][SourceAccountId]/[SourceRegion]/[SourceBucket]/[YYYY]/[MM]/[DD]/[YYYY]-[MM]-[DD]-[hh]-[mm]-[ss]-[UniqueString]``  PartitionedPrefix defaults to EventTime delivery when server access logs are delivered.
  final pulumi.Input<PartitionedPrefixResponse?>? partitionedPrefix,

  /// This format defaults the prefix to the given log file prefix for delivering server access log file.
  final pulumi.Input<dynamic>? simplePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionedPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionedPrefixResponse,
            Map<String, dynamic>
          >(partitionedPrefix, (value) => value.toMap()),
      'simplePrefix': ?simplePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionedPrefix: pulumi.decodeOptionalObjectInput(
        map['partitionedPrefix'],
        PartitionedPrefixResponse.fromMap,
      ),
      simplePrefix: pulumi.decodeOptionalInput(
        map['simplePrefix'],
        (value) => value,
      ),
    );
  }
}
