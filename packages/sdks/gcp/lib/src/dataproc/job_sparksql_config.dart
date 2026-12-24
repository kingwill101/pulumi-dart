// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_sparksql_config_logging_config.dart';

class const JobSparksqlConfig({
  /// HCFS URIs of jar files to be added to the Spark CLASSPATH.
  ///
  /// * `logging_config.driver_log_levels`- (Required) The per-package log levels for the driver. This may include 'root' package name to configure rootLogger. Examples: 'com.google = FATAL', 'root = INFO', 'org.apache = DEBUG'
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The runtime logging config of the job
  final pulumi.Input<JobSparksqlConfigLoggingConfig?>? loggingConfig,

  /// A mapping of property names to values, used to configure Spark SQL's SparkConf. Properties that conflict with values set by the Cloud Dataproc API may be overwritten.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The HCFS URI of the script that contains SQL queries.
  /// Conflicts with `queryList`
  final pulumi.Input<String?>? queryFileUri,

  /// The list of SQL queries or statements to execute as part of the job.
  /// Conflicts with `queryFileUri`
  final pulumi.Input<List<String>?>? queryLists,

  /// Mapping of query variable names to values (equivalent to the Spark SQL command: `SET name="value";`).
  final pulumi.Input<Map<String, String>?>? scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': ?jarFileUris,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobSparksqlConfigLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'properties': ?properties,
      'queryFileUri': ?queryFileUri,
      'queryLists': ?queryLists,
      'scriptVariables': ?scriptVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        JobSparksqlConfigLoggingConfig.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeOptionalInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryLists: pulumi.decodeOptionalInput(
        map['queryLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scriptVariables: pulumi.decodeOptionalInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
