// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_spark_application_spark_sql_application_config_query_list.dart';

class const GdcSparkApplicationSparkSqlApplicationConfig({
  /// HCFS URIs of jar files to be added to the Spark CLASSPATH.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The HCFS URI of the script that contains SQL queries.
  final pulumi.Input<String?>? queryFileUri,

  /// Represents a list of queries.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkSqlApplicationConfigQueryList?>?
  queryList,

  /// Mapping of query variable names to values (equivalent to the Spark SQL command: SET `name="value";`).
  final pulumi.Input<Map<String, String>?>? scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': ?jarFileUris,
      'queryFileUri': ?queryFileUri,
      'queryList':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationSparkSqlApplicationConfigQueryList,
            Map<String, dynamic>
          >(queryList, (value) => value.toMap()),
      'scriptVariables': ?scriptVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryFileUri: pulumi.decodeOptionalInput(
        map['queryFileUri'],
        pulumi.decodeString,
      ),
      queryList: pulumi.decodeOptionalObjectInput(
        map['queryList'],
        GdcSparkApplicationSparkSqlApplicationConfigQueryList.fromMap,
      ),
      scriptVariables: pulumi.decodeOptionalInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
