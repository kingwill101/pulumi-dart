// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config.dart';
import 'py_spark_batch.dart';
import 'runtime_config.dart';
import 'spark_batch.dart';
import 'spark_rbatch.dart';
import 'spark_sql_batch.dart';

/// {@template pulumi_dataproc_v1_batch_args_doc}
/// The set of arguments for Batch.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_batch_args_doc}
class const BatchArgs({
  /// Optional. The ID to use for the batch, which will become the final component of the batch's resource name.This value must be 4-63 characters. Valid characters are /[a-z][0-9]-/.
  final pulumi.Input<String?>? batchId,

  /// Optional. Environment configuration for the batch execution.
  final pulumi.Input<EnvironmentConfig?>? environmentConfig,

  /// Optional. The labels to associate with this batch. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a batch.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. PySpark batch config.
  final pulumi.Input<PySparkBatch?>? pysparkBatch,

  /// Optional. A unique ID used to identify the request. If the service receives two CreateBatchRequest (https://cloud.google.com/dataproc/docs/reference/rpc/google.cloud.dataproc.v1#google.cloud.dataproc.v1.CreateBatchRequest)s with the same request_id, the second request is ignored and the Operation that corresponds to the first Batch created and stored in the backend is returned.Recommendation: Set this value to a UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier).The value must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). The maximum length is 40 characters.
  final pulumi.Input<String?>? requestId,

  /// Optional. Runtime configuration for the batch execution.
  final pulumi.Input<RuntimeConfig?>? runtimeConfig,

  /// Optional. Spark batch config.
  final pulumi.Input<SparkBatch?>? sparkBatch,

  /// Optional. SparkR batch config.
  final pulumi.Input<SparkRBatch?>? sparkRBatch,

  /// Optional. SparkSql batch config.
  final pulumi.Input<SparkSqlBatch?>? sparkSqlBatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchId': ?batchId,
      'environmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfig,
            Map<String, dynamic>
          >(environmentConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'pysparkBatch':
          ?pulumi.Input.mapOptionalInputValue<
            PySparkBatch,
            Map<String, dynamic>
          >(pysparkBatch, (value) => value.toMap()),
      'requestId': ?requestId,
      'runtimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
      'sparkBatch':
          ?pulumi.Input.mapOptionalInputValue<SparkBatch, Map<String, dynamic>>(
            sparkBatch,
            (value) => value.toMap(),
          ),
      'sparkRBatch':
          ?pulumi.Input.mapOptionalInputValue<
            SparkRBatch,
            Map<String, dynamic>
          >(sparkRBatch, (value) => value.toMap()),
      'sparkSqlBatch':
          ?pulumi.Input.mapOptionalInputValue<
            SparkSqlBatch,
            Map<String, dynamic>
          >(sparkSqlBatch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchId: pulumi.decodeOptionalInput(map['batchId'], pulumi.decodeString),
      environmentConfig: pulumi.decodeOptionalObjectInput(
        map['environmentConfig'],
        EnvironmentConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pysparkBatch: pulumi.decodeOptionalObjectInput(
        map['pysparkBatch'],
        PySparkBatch.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      runtimeConfig: pulumi.decodeOptionalObjectInput(
        map['runtimeConfig'],
        RuntimeConfig.fromMap,
      ),
      sparkBatch: pulumi.decodeOptionalObjectInput(
        map['sparkBatch'],
        SparkBatch.fromMap,
      ),
      sparkRBatch: pulumi.decodeOptionalObjectInput(
        map['sparkRBatch'],
        SparkRBatch.fromMap,
      ),
      sparkSqlBatch: pulumi.decodeOptionalObjectInput(
        map['sparkSqlBatch'],
        SparkSqlBatch.fromMap,
      ),
    );
  }
}
