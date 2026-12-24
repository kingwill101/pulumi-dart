// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A configuration for running Apache Spark SQL (https://spark.apache.org/sql/) queries as a batch workload.
class const SparkSqlBatchResponse({
  /// Optional. HCFS URIs of jar files to be added to the Spark CLASSPATH.
  required final pulumi.Input<List<String>> jarFileUris,

  /// The HCFS URI of the script that contains Spark SQL queries to execute.
  required final pulumi.Input<String> queryFileUri,

  /// Optional. Mapping of query variable names to values (equivalent to the Spark SQL command: SET name="value";).
  required final pulumi.Input<Map<String, String>> queryVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': jarFileUris,
      'queryFileUri': queryFileUri,
      'queryVariables': queryVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jarFileUris: pulumi.decodeInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryVariables: pulumi.decodeInput(
        map['queryVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
