// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_response_dataproc_v1beta2.dart';
import 'query_list_response_dataproc_v1beta2.dart';

/// A Dataproc job for running Apache Pig (https://pig.apache.org/) queries on YARN.
class const PigJobResponseDataprocV1beta2({
  /// Optional. Whether to continue executing queries if a query fails. The default value is false. Setting to true can be useful when executing independent parallel queries.
  required final pulumi.Input<bool> continueOnFailure,

  /// Optional. HCFS URIs of jar files to add to the CLASSPATH of the Pig Client and Hadoop MapReduce (MR) tasks. Can contain Pig UDFs.
  required final pulumi.Input<List<String>> jarFileUris,

  /// Optional. The runtime log config for job execution.
  required final pulumi.Input<LoggingConfigResponseDataprocV1beta2>
  loggingConfig,

  /// Optional. A mapping of property names to values, used to configure Pig. Properties that conflict with values set by the Dataproc API may be overwritten. Can include properties set in /etc/hadoop/conf/*-site.xml, /etc/pig/conf/pig.properties, and classes in user code.
  required final pulumi.Input<Map<String, String>> properties,

  /// The HCFS URI of the script that contains the Pig queries.
  required final pulumi.Input<String> queryFileUri,

  /// A list of queries.
  required final pulumi.Input<QueryListResponseDataprocV1beta2> queryList,

  /// Optional. Mapping of query variable names to values (equivalent to the Pig command: name=[value]).
  required final pulumi.Input<Map<String, String>> scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnFailure': continueOnFailure,
      'jarFileUris': jarFileUris,
      'loggingConfig':
          pulumi.Input.mapInputValue<
            LoggingConfigResponseDataprocV1beta2,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'properties': properties,
      'queryFileUri': queryFileUri,
      'queryList':
          pulumi.Input.mapInputValue<
            QueryListResponseDataprocV1beta2,
            Map<String, dynamic>
          >(queryList, (value) => value.toMap()),
      'scriptVariables': scriptVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueOnFailure: pulumi.decodeInput(
        map['continueOnFailure'],
        pulumi.decodeBool,
      ),
      jarFileUris: pulumi.decodeInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        LoggingConfigResponseDataprocV1beta2.fromMap,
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
      scriptVariables: pulumi.decodeInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
