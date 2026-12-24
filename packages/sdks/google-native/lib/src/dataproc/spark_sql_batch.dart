// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A configuration for running Apache Spark SQL (https://spark.apache.org/sql/) queries as a batch workload.
class const SparkSqlBatch({
  /// Optional. HCFS URIs of jar files to be added to the Spark CLASSPATH.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The HCFS URI of the script that contains Spark SQL queries to execute.
  required final pulumi.Input<String> queryFileUri,

  /// Optional. Mapping of query variable names to values (equivalent to the Spark SQL command: SET name="value";).
  final pulumi.Input<Map<String, String>?>? queryVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': ?jarFileUris,
      'queryFileUri': queryFileUri,
      'queryVariables': ?queryVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryVariables: pulumi.decodeOptionalInput(
        map['queryVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
