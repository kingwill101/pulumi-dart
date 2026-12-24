// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_response_dataproc_v1beta2.dart';
import 'query_list_response_dataproc_v1beta2.dart';

/// A Dataproc job for running Presto (https://prestosql.io/) queries. IMPORTANT: The Dataproc Presto Optional Component (https://cloud.google.com/dataproc/docs/concepts/components/presto) must be enabled when the cluster is created to submit a Presto job to the cluster.
class const PrestoJobResponseDataprocV1beta2({
  /// Optional. Presto client tags to attach to this query
  required final pulumi.Input<List<String>> clientTags,

  /// Optional. Whether to continue executing queries if a query fails. The default value is false. Setting to true can be useful when executing independent parallel queries.
  required final pulumi.Input<bool> continueOnFailure,

  /// Optional. The runtime log config for job execution.
  required final pulumi.Input<LoggingConfigResponseDataprocV1beta2>
  loggingConfig,

  /// Optional. The format in which query output will be displayed. See the Presto documentation for supported output formats
  required final pulumi.Input<String> outputFormat,

  /// Optional. A mapping of property names to values. Used to set Presto session properties (https://prestodb.io/docs/current/sql/set-session.html) Equivalent to using the --session flag in the Presto CLI
  required final pulumi.Input<Map<String, String>> properties,

  /// The HCFS URI of the script that contains SQL queries.
  required final pulumi.Input<String> queryFileUri,

  /// A list of queries.
  required final pulumi.Input<QueryListResponseDataprocV1beta2> queryList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTags': clientTags,
      'continueOnFailure': continueOnFailure,
      'loggingConfig':
          pulumi.Input.mapInputValue<
            LoggingConfigResponseDataprocV1beta2,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'outputFormat': outputFormat,
      'properties': properties,
      'queryFileUri': queryFileUri,
      'queryList':
          pulumi.Input.mapInputValue<
            QueryListResponseDataprocV1beta2,
            Map<String, dynamic>
          >(queryList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientTags: pulumi.decodeInput(
        map['clientTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      continueOnFailure: pulumi.decodeInput(
        map['continueOnFailure'],
        pulumi.decodeBool,
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        LoggingConfigResponseDataprocV1beta2.fromMap,
      ),
      outputFormat: pulumi.decodeInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryList: pulumi.decodeObjectInput(
        map['queryList'],
        QueryListResponseDataprocV1beta2.fromMap,
      ),
    );
  }
}
