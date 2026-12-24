// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_oracle_source_config_exclude_objects.dart';
import 'stream_source_config_oracle_source_config_include_objects.dart';

class const StreamSourceConfigOracleSourceConfig({
  /// Configuration to drop large object values.
  final pulumi.Input<Map<String, dynamic>?>? dropLargeObjects,

  /// Oracle objects to exclude from the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigOracleSourceConfigExcludeObjects?>?
  excludeObjects,

  /// Oracle objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigOracleSourceConfigIncludeObjects?>?
  includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative.
  /// If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non negative.
  /// If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,

  /// Configuration to drop large object values.
  final pulumi.Input<Map<String, dynamic>?>? streamLargeObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropLargeObjects': ?dropLargeObjects,
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigOracleSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigOracleSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
      'streamLargeObjects': ?streamLargeObjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropLargeObjects: pulumi.decodeOptionalInput(
        map['dropLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigOracleSourceConfigExcludeObjects.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigOracleSourceConfigIncludeObjects.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
      streamLargeObjects: pulumi.decodeOptionalInput(
        map['streamLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
