// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevelStorageMetricsSelectionCriteria({
  /// Delimiter of the selection criteria being used.
  final pulumi.Input<String?>? delimiter,

  /// Max depth of the selection criteria.
  final pulumi.Input<int?>? maxDepth,

  /// Minimum number of storage bytes percentage whose metrics will be selected.
  final pulumi.Input<double?>? minStorageBytesPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': ?delimiter,
      'maxDepth': ?maxDepth,
      'minStorageBytesPercentage': ?minStorageBytesPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      maxDepth: pulumi.decodeOptionalInput(map['maxDepth'], pulumi.decodeInt),
      minStorageBytesPercentage: pulumi.decodeOptionalInput(
        map['minStorageBytesPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
