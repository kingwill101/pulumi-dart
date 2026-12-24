// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_presto_config_logging_config.dart';

class const JobPrestoConfig({
  /// Presto client tags to attach to this query.
  final pulumi.Input<List<String>?>? clientTags,

  /// Whether to continue executing queries if a query fails. Setting to true can be useful when executing independent parallel queries. Defaults to false.
  final pulumi.Input<bool?>? continueOnFailure,

  /// The runtime logging config of the job
  final pulumi.Input<JobPrestoConfigLoggingConfig?>? loggingConfig,

  /// The format in which query output will be displayed. See the Presto documentation for supported output formats.
  ///
  /// * `logging_config.driver_log_levels`- (Required) The per-package log levels for the driver. This may include 'root' package name to configure rootLogger. Examples: 'com.google = FATAL', 'root = INFO', 'org.apache = DEBUG'
  final pulumi.Input<String?>? outputFormat,

  /// A mapping of property names to values. Used to set Presto session properties Equivalent to using the --session flag in the Presto CLI.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The HCFS URI of the script that contains SQL queries.
  /// Conflicts with `queryList`
  final pulumi.Input<String?>? queryFileUri,

  /// The list of SQL queries or statements to execute as part of the job.
  /// Conflicts with `queryFileUri`
  final pulumi.Input<List<String>?>? queryLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTags': ?clientTags,
      'continueOnFailure': ?continueOnFailure,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobPrestoConfigLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'outputFormat': ?outputFormat,
      'properties': ?properties,
      'queryFileUri': ?queryFileUri,
      'queryLists': ?queryLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientTags: pulumi.decodeOptionalInput(
        map['clientTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      continueOnFailure: pulumi.decodeOptionalInput(
        map['continueOnFailure'],
        pulumi.decodeBool,
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        JobPrestoConfigLoggingConfig.fromMap,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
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
    );
  }
}
