// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_job_spark_sql_job_logging_config.dart';
import 'workflow_template_job_spark_sql_job_query_list.dart';

class const WorkflowTemplateJobSparkSqlJob({
  /// HCFS URIs of jar files to be added to the Spark CLASSPATH.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The runtime log config for job execution.
  final pulumi.Input<WorkflowTemplateJobSparkSqlJobLoggingConfig?>?
  loggingConfig,

  /// A mapping of property names to values, used to configure Spark SQL's SparkConf. Properties that conflict with values set by the Dataproc API may be overwritten.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The HCFS URI of the script that contains SQL queries.
  final pulumi.Input<String?>? queryFileUri,

  /// A list of queries.
  final pulumi.Input<WorkflowTemplateJobSparkSqlJobQueryList?>? queryList,

  /// Mapping of query variable names to values (equivalent to the Spark SQL command: SET `name="value";`).
  final pulumi.Input<Map<String, String>?>? scriptVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jarFileUris': ?jarFileUris,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplateJobSparkSqlJobLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'properties': ?properties,
      'queryFileUri': ?queryFileUri,
      'queryList':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplateJobSparkSqlJobQueryList,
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
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        WorkflowTemplateJobSparkSqlJobLoggingConfig.fromMap,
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
        WorkflowTemplateJobSparkSqlJobQueryList.fromMap,
      ),
      scriptVariables: pulumi.decodeOptionalInput(
        map['scriptVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
