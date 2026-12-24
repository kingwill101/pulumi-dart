// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_response.dart';
import 'query_list_response.dart';

/// A Dataproc job for running Apache Spark SQL (https://spark.apache.org/sql/) queries.
class const SparkSqlJobResponse({
  /// Optional. HCFS URIs of jar files to be added to the Spark CLASSPATH.
  required final pulumi.Input<List<String>> jarFileUris,

  /// Optional. The runtime log config for job execution.
  required final pulumi.Input<LoggingConfigResponse> loggingConfig,

  /// Optional. A mapping of property names to values, used to configure Spark SQL's SparkConf. Properties that conflict with values set by the Dataproc API might be overwritten.
  required final pulumi.Input<Map<String, String>> properties,

  /// The HCFS URI of the script that contains SQL queries.
  required final pulumi.Input<String> queryFileUri,

  /// A list of queries.
  required final pulumi.Input<QueryListResponse> queryList,

  /// Optional. Mapping of query variable names to values (equivalent to the Spark SQL command: SET name="value";).
  required final pulumi.Input<Map<String, String>> scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': jarFileUris,
      'loggingConfig':
          pulumi.Input.mapInputValue<
            LoggingConfigResponse,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'properties': properties,
      'queryFileUri': queryFileUri,
      'queryList':
          pulumi.Input.mapInputValue<QueryListResponse, Map<String, dynamic>>(
            queryList,
            (value) => value.toMap(),
          ),
      'scriptVariables': scriptVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jarFileUris: pulumi.decodeInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        LoggingConfigResponse.fromMap,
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
        QueryListResponse.fromMap,
      ),
      scriptVariables: pulumi.decodeInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
