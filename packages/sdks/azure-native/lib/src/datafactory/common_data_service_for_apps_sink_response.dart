// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity Common Data Service for Apps sink.
class const CommonDataServiceForAppsSinkResponse({
  /// The logical name of the alternate key which will be used when upserting records. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? alternateKeyName,

  /// Controls the bypass of Dataverse custom business logic. Type: string (or Expression with resultType string). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? bypassBusinessLogicExecution,

  /// Controls the bypass of Power Automate flows. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? bypassPowerAutomateFlows,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The flag indicating whether to ignore null values from input dataset (except key fields) during write operation. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? ignoreNullValues,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Copy sink type.
  /// Expected value is 'CommonDataServiceForAppsSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,

  /// The write behavior for the operation.
  required final pulumi.Input<String> writeBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateKeyName': ?alternateKeyName,
      'bypassBusinessLogicExecution': ?bypassBusinessLogicExecution,
      'bypassPowerAutomateFlows': ?bypassPowerAutomateFlows,
      'disableMetricsCollection': ?disableMetricsCollection,
      'ignoreNullValues': ?ignoreNullValues,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'type': type,
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
      'writeBehavior': writeBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateKeyName: pulumi.decodeOptionalInput(
        map['alternateKeyName'],
        (value) => value,
      ),
      bypassBusinessLogicExecution: pulumi.decodeOptionalInput(
        map['bypassBusinessLogicExecution'],
        (value) => value,
      ),
      bypassPowerAutomateFlows: pulumi.decodeOptionalInput(
        map['bypassPowerAutomateFlows'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      ignoreNullValues: pulumi.decodeOptionalInput(
        map['ignoreNullValues'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      sinkRetryCount: pulumi.decodeOptionalInput(
        map['sinkRetryCount'],
        (value) => value,
      ),
      sinkRetryWait: pulumi.decodeOptionalInput(
        map['sinkRetryWait'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      writeBatchSize: pulumi.decodeOptionalInput(
        map['writeBatchSize'],
        (value) => value,
      ),
      writeBatchTimeout: pulumi.decodeOptionalInput(
        map['writeBatchTimeout'],
        (value) => value,
      ),
      writeBehavior: pulumi.decodeInput(
        map['writeBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
