// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_dataproc_v1beta2.dart';
import 'query_list_dataproc_v1beta2.dart';

/// A Dataproc job for running Apache Pig (https://pig.apache.org/) queries on YARN.
class const PigJobDataprocV1beta2({
  /// Optional. Whether to continue executing queries if a query fails. The default value is false. Setting to true can be useful when executing independent parallel queries.
  final pulumi.Input<bool?>? continueOnFailure,

  /// Optional. HCFS URIs of jar files to add to the CLASSPATH of the Pig Client and Hadoop MapReduce (MR) tasks. Can contain Pig UDFs.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// Optional. The runtime log config for job execution.
  final pulumi.Input<LoggingConfigDataprocV1beta2?>? loggingConfig,

  /// Optional. A mapping of property names to values, used to configure Pig. Properties that conflict with values set by the Dataproc API may be overwritten. Can include properties set in /etc/hadoop/conf/*-site.xml, /etc/pig/conf/pig.properties, and classes in user code.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The HCFS URI of the script that contains the Pig queries.
  final pulumi.Input<String?>? queryFileUri,

  /// A list of queries.
  final pulumi.Input<QueryListDataprocV1beta2?>? queryList,

  /// Optional. Mapping of query variable names to values (equivalent to the Pig command: name=[value]).
  final pulumi.Input<Map<String, String>?>? scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnFailure': ?continueOnFailure,
      'jarFileUris': ?jarFileUris,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfigDataprocV1beta2,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'properties': ?properties,
      'queryFileUri': ?queryFileUri,
      'queryList':
          ?pulumi.Input.mapOptionalInputValue<
            QueryListDataprocV1beta2,
            Map<String, dynamic>
          >(queryList, (value) => value.toMap()),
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
        LoggingConfigDataprocV1beta2.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeOptionalInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryList: pulumi.decodeOptionalObjectInput(
        map['queryList'],
        QueryListDataprocV1beta2.fromMap,
      ),
      scriptVariables: pulumi.decodeOptionalInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
