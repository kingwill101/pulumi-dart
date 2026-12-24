// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_pig_config_logging_config.dart';

class const JobPigConfig({
  /// Whether to continue executing queries if a query fails. The default value is false. Setting to true can be useful when executing independent parallel queries. Defaults to false.
  final pulumi.Input<bool?>? continueOnFailure,

  /// HCFS URIs of jar files to add to the CLASSPATH of the Pig Client and Hadoop MapReduce (MR) tasks. Can contain Pig UDFs.
  ///
  /// * `logging_config.driver_log_levels`- (Required) The per-package log levels for the driver. This may include 'root' package name to configure rootLogger. Examples: 'com.google = FATAL', 'root = INFO', 'org.apache = DEBUG'
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The runtime logging config of the job
  final pulumi.Input<JobPigConfigLoggingConfig?>? loggingConfig,

  /// A mapping of property names to values, used to configure Pig. Properties that conflict with values set by the Cloud Dataproc API may be overwritten. Can include properties set in `/etc/hadoop/conf/*-site.xml`, `/etc/pig/conf/pig.properties`, and classes in user code.
  final pulumi.Input<Map<String, String>?>? properties,

  /// HCFS URI of file containing Hive script to execute as the job.
  /// Conflicts with `queryList`
  final pulumi.Input<String?>? queryFileUri,

  /// The list of Hive queries or statements to execute as part of the job.
  /// Conflicts with `queryFileUri`
  final pulumi.Input<List<String>?>? queryLists,

  /// Mapping of query variable names to values (equivalent to the Pig command: `name=[value]`).
  final pulumi.Input<Map<String, String>?>? scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnFailure': ?continueOnFailure,
      'jarFileUris': ?jarFileUris,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobPigConfigLoggingConfig,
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
      continueOnFailure: pulumi.decodeOptionalInput(
        map['continueOnFailure'],
        pulumi.decodeBool,
      ),
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        JobPigConfigLoggingConfig.fromMap,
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
