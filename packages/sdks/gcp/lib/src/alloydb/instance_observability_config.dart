// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceObservabilityConfig({
  /// Whether assistive experiences are enabled for this AlloyDB instance.
  final pulumi.Input<bool?>? assistiveExperiencesEnabled,

  /// Observability feature status for an instance.
  final pulumi.Input<bool?>? enabled,

  /// Query string length. The default value is 10240. Any integer between 1024 and 100000 is considered valid.
  final pulumi.Input<int?>? maxQueryStringLength,

  /// Preserve comments in the query string.
  final pulumi.Input<bool?>? preserveComments,

  /// Number of query execution plans captured by Insights per minute for all queries combined. The default value is 5. Any integer between 0 and 200 is considered valid.
  final pulumi.Input<int?>? queryPlansPerMinute,

  /// Record application tags for an instance. This flag is turned "on" by default.
  final pulumi.Input<bool?>? recordApplicationTags,

  /// Track actively running queries. If not set, default value is "off".
  final pulumi.Input<bool?>? trackActiveQueries,

  /// Track client address for an instance. If not set, default value is "off".
  final pulumi.Input<bool?>? trackClientAddress,

  /// Record wait event types during query execution for an instance.
  final pulumi.Input<bool?>? trackWaitEventTypes,

  /// Record wait events during query execution for an instance.
  final pulumi.Input<bool?>? trackWaitEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assistiveExperiencesEnabled': ?assistiveExperiencesEnabled,
      'enabled': ?enabled,
      'maxQueryStringLength': ?maxQueryStringLength,
      'preserveComments': ?preserveComments,
      'queryPlansPerMinute': ?queryPlansPerMinute,
      'recordApplicationTags': ?recordApplicationTags,
      'trackActiveQueries': ?trackActiveQueries,
      'trackClientAddress': ?trackClientAddress,
      'trackWaitEventTypes': ?trackWaitEventTypes,
      'trackWaitEvents': ?trackWaitEvents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assistiveExperiencesEnabled: pulumi.decodeOptionalInput(
        map['assistiveExperiencesEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxQueryStringLength: pulumi.decodeOptionalInput(
        map['maxQueryStringLength'],
        pulumi.decodeInt,
      ),
      preserveComments: pulumi.decodeOptionalInput(
        map['preserveComments'],
        pulumi.decodeBool,
      ),
      queryPlansPerMinute: pulumi.decodeOptionalInput(
        map['queryPlansPerMinute'],
        pulumi.decodeInt,
      ),
      recordApplicationTags: pulumi.decodeOptionalInput(
        map['recordApplicationTags'],
        pulumi.decodeBool,
      ),
      trackActiveQueries: pulumi.decodeOptionalInput(
        map['trackActiveQueries'],
        pulumi.decodeBool,
      ),
      trackClientAddress: pulumi.decodeOptionalInput(
        map['trackClientAddress'],
        pulumi.decodeBool,
      ),
      trackWaitEventTypes: pulumi.decodeOptionalInput(
        map['trackWaitEventTypes'],
        pulumi.decodeBool,
      ),
      trackWaitEvents: pulumi.decodeOptionalInput(
        map['trackWaitEvents'],
        pulumi.decodeBool,
      ),
    );
  }
}
