// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_spanner_source_config_exclude_objects.dart';
import 'stream_source_config_spanner_source_config_include_objects.dart';

class const StreamSourceConfigSpannerSourceConfig({
  /// Whether to use DataBoost for backfill queries.
  final pulumi.Input<bool?>? backfillDataBoostEnabled,

  /// The Spanner change stream name to use.
  final pulumi.Input<String?>? changeStreamName,

  /// Spanner objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSpannerSourceConfigExcludeObjects?>?
  excludeObjects,

  /// The FGAC role to use for Spanner queries.
  final pulumi.Input<String?>? fgacRole,

  /// Spanner objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSpannerSourceConfigIncludeObjects?>?
  includeObjects,

  /// Max concurrent backfill tasks.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Max concurrent CDC tasks.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,

  /// The RPC priority to use for Spanner queries.
  /// Possible values are: `LOW`, `MEDIUM`, `HIGH`.
  final pulumi.Input<String?>? spannerRpcPriority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backfillDataBoostEnabled': ?backfillDataBoostEnabled,
      'changeStreamName': ?changeStreamName,
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSpannerSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'fgacRole': ?fgacRole,
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSpannerSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
      'spannerRpcPriority': ?spannerRpcPriority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backfillDataBoostEnabled: pulumi.decodeOptionalInput(
        map['backfillDataBoostEnabled'],
        pulumi.decodeBool,
      ),
      changeStreamName: pulumi.decodeOptionalInput(
        map['changeStreamName'],
        pulumi.decodeString,
      ),
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigSpannerSourceConfigExcludeObjects.fromMap,
      ),
      fgacRole: pulumi.decodeOptionalInput(
        map['fgacRole'],
        pulumi.decodeString,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigSpannerSourceConfigIncludeObjects.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
      spannerRpcPriority: pulumi.decodeOptionalInput(
        map['spannerRpcPriority'],
        pulumi.decodeString,
      ),
    );
  }
}
