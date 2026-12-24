// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mysql_source_config_exclude_objects.dart';
import 'stream_source_config_mysql_source_config_include_objects.dart';

class const StreamSourceConfigMysqlSourceConfig({
  /// CDC reader reads from binary logs replication cdc method.
  final pulumi.Input<Map<String, dynamic>?>? binaryLogPosition,

  /// MySQL objects to exclude from the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMysqlSourceConfigExcludeObjects?>?
  excludeObjects,

  /// CDC reader reads from gtid based replication.
  final pulumi.Input<Map<String, dynamic>?>? gtid,

  /// MySQL objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMysqlSourceConfigIncludeObjects?>?
  includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative.
  /// If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non negative.
  /// If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryLogPosition': ?binaryLogPosition,
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMysqlSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'gtid': ?gtid,
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMysqlSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryLogPosition: pulumi.decodeOptionalInput(
        map['binaryLogPosition'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigMysqlSourceConfigExcludeObjects.fromMap,
      ),
      gtid: pulumi.decodeOptionalInput(
        map['gtid'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigMysqlSourceConfigIncludeObjects.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
    );
  }
}
