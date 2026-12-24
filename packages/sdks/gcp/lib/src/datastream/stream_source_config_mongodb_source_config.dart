// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_exclude_objects.dart';
import 'stream_source_config_mongodb_source_config_include_objects.dart';

class const StreamSourceConfigMongodbSourceConfig({
  /// MongoDB collections to include in the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMongodbSourceConfigExcludeObjects?>?
  excludeObjects,

  /// MongoDB collections to include in the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMongodbSourceConfigIncludeObjects?>?
  includeObjects,

  /// Optional. Maximum number of concurrent backfill tasks. The number
  /// should be non-negative and less than or equal to 50. If not set
  /// (or set to 0), the system''s default value is used
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMongodbSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMongodbSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigMongodbSourceConfigExcludeObjects.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigMongodbSourceConfigIncludeObjects.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
    );
  }
}
