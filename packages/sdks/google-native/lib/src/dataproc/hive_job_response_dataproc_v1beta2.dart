// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_list_response_dataproc_v1beta2.dart';

/// A Dataproc job for running Apache Hive (https://hive.apache.org/) queries on YARN.
class const HiveJobResponseDataprocV1beta2({
  /// Optional. Whether to continue executing queries if a query fails. The default value is false. Setting to true can be useful when executing independent parallel queries.
  required final pulumi.Input<bool> continueOnFailure,

  /// Optional. HCFS URIs of jar files to add to the CLASSPATH of the Hive server and Hadoop MapReduce (MR) tasks. Can contain Hive SerDes and UDFs.
  required final pulumi.Input<List<String>> jarFileUris,

  /// Optional. A mapping of property names and values, used to configure Hive. Properties that conflict with values set by the Dataproc API may be overwritten. Can include properties set in /etc/hadoop/conf/*-site.xml, /etc/hive/conf/hive-site.xml, and classes in user code.
  required final pulumi.Input<Map<String, String>> properties,

  /// The HCFS URI of the script that contains Hive queries.
  required final pulumi.Input<String> queryFileUri,

  /// A list of queries.
  required final pulumi.Input<QueryListResponseDataprocV1beta2> queryList,

  /// Optional. Mapping of query variable names to values (equivalent to the Hive command: SET name="value";).
  required final pulumi.Input<Map<String, String>> scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnFailure': continueOnFailure,
      'jarFileUris': jarFileUris,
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
