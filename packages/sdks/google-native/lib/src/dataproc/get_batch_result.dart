// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_response.dart';
import 'py_spark_batch_response.dart';
import 'runtime_config_response.dart';
import 'runtime_info_response.dart';
import 'spark_batch_response.dart';
import 'spark_rbatch_response.dart';
import 'spark_sql_batch_response.dart';
import 'state_history_response.dart';

/// Result data returned by getBatch.
class const GetBatchResult({
  /// The time when the batch was created.
  final String? createTime,

  /// The email address of the user who created the batch.
  final String? creator,

  /// Optional. Environment configuration for the batch execution.
  final EnvironmentConfigResponse? environmentConfig,

  /// Optional. The labels to associate with this batch. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a batch.
  final Map<String, String>? labels,

  /// The resource name of the batch.
  final String? name,

  /// The resource name of the operation associated with this batch.
  final String? operation,

  /// Optional. PySpark batch config.
  final PySparkBatchResponse? pysparkBatch,

  /// Optional. Runtime configuration for the batch execution.
  final RuntimeConfigResponse? runtimeConfig,

  /// Runtime information about batch execution.
  final RuntimeInfoResponse? runtimeInfo,

  /// Optional. Spark batch config.
  final SparkBatchResponse? sparkBatch,

  /// Optional. SparkR batch config.
  final SparkRBatchResponse? sparkRBatch,

  /// Optional. SparkSql batch config.
  final SparkSqlBatchResponse? sparkSqlBatch,

  /// The state of the batch.
  final String? state,

  /// Historical state information for the batch.
  final List<StateHistoryResponse>? stateHistory,

  /// Batch state details, such as a failure description if the state is FAILED.
  final String? stateMessage,

  /// The time when the batch entered a current state.
  final String? stateTime,

  /// A batch UUID (Unique Universal Identifier). The service generates this value when it creates the batch.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creator': ?creator,
      'environmentConfig': ?environmentConfig?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'operation': ?operation,
      'pysparkBatch': ?pysparkBatch?.toMap(),
      'runtimeConfig': ?runtimeConfig?.toMap(),
      'runtimeInfo': ?runtimeInfo?.toMap(),
      'sparkBatch': ?sparkBatch?.toMap(),
      'sparkRBatch': ?sparkRBatch?.toMap(),
      'sparkSqlBatch': ?sparkSqlBatch?.toMap(),
      'state': ?state,
      'stateHistory': ?switch (stateHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StateHistoryResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'stateMessage': ?stateMessage,
      'stateTime': ?stateTime,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      environmentConfig: pulumi.decodeNullableObject(
        map['environmentConfig'],
        EnvironmentConfigResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operation: pulumi.decodeOptional(map['operation'], pulumi.decodeString),
      pysparkBatch: pulumi.decodeNullableObject(
        map['pysparkBatch'],
        PySparkBatchResponse.fromMap,
      ),
      runtimeConfig: pulumi.decodeNullableObject(
        map['runtimeConfig'],
        RuntimeConfigResponse.fromMap,
      ),
      runtimeInfo: pulumi.decodeNullableObject(
        map['runtimeInfo'],
        RuntimeInfoResponse.fromMap,
      ),
      sparkBatch: pulumi.decodeNullableObject(
        map['sparkBatch'],
        SparkBatchResponse.fromMap,
      ),
      sparkRBatch: pulumi.decodeNullableObject(
        map['sparkRBatch'],
        SparkRBatchResponse.fromMap,
      ),
      sparkSqlBatch: pulumi.decodeNullableObject(
        map['sparkSqlBatch'],
        SparkSqlBatchResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateHistory: pulumi.decodeOptional(
        map['stateHistory'],
        (value) => pulumi.decodeObjectList(value, StateHistoryResponse.fromMap),
      ),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
