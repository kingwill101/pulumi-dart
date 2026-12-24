// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableExternalDataConfigurationHivePartitioningOption({
  /// When set, what mode of hive partitioning to use when reading data.
  required final pulumi.Input<String> mode,

  /// If set to true, queries over this table require a partition filter that can be used for partition elimination to be specified.
  required final pulumi.Input<bool> requirePartitionFilter,

  /// When hive partition detection is requested, a common for all source uris must be required. The prefix must end immediately before the partition key encoding begins.
  required final pulumi.Input<String> sourceUriPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'requirePartitionFilter': requirePartitionFilter,
      'sourceUriPrefix': sourceUriPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      requirePartitionFilter: pulumi.decodeInput(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      sourceUriPrefix: pulumi.decodeInput(
        map['sourceUriPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
