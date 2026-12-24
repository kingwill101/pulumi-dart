import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'append_variable_activity.dart';
import 'azure_data_explorer_command_activity.dart';
import 'azure_function_activity.dart';
import 'azure_mlbatch_execution_activity.dart';
import 'azure_mlexecute_pipeline_activity.dart';
import 'azure_mlupdate_resource_activity.dart';
import 'control_activity.dart';
import 'copy_activity.dart';
import 'custom_activity.dart';
import 'data_lake_analytics_usqlactivity.dart';
import 'databricks_job_activity.dart';
import 'databricks_notebook_activity.dart';
import 'databricks_spark_jar_activity.dart';
import 'databricks_spark_python_activity.dart';
import 'delete_activity.dart';
import 'execute_data_flow_activity.dart';
import 'execute_pipeline_activity.dart';
import 'execute_ssispackage_activity.dart';
import 'execute_wrangling_dataflow_activity.dart';
import 'execution_activity.dart';
import 'expression.dart';
import 'fail_activity.dart';
import 'filter_activity.dart';
import 'for_each_activity.dart';
import 'get_metadata_activity.dart';
import 'hdinsight_hive_activity.dart';
import 'hdinsight_map_reduce_activity.dart';
import 'hdinsight_pig_activity.dart';
import 'hdinsight_spark_activity.dart';
import 'hdinsight_streaming_activity.dart';
import 'if_condition_activity.dart';
import 'lookup_activity.dart';
import 'script_activity.dart';
import 'set_variable_activity.dart';
import 'sql_server_stored_procedure_activity.dart';
import 'switch_activity.dart';
import 'synapse_notebook_activity.dart';
import 'synapse_spark_job_definition_activity.dart';
import 'user_property.dart';
import 'validation_activity.dart';
import 'wait_activity.dart';
import 'web_activity.dart';
import 'web_hook_activity.dart';

/// This activity executes inner activities until the specified boolean expression results to true or timeout is reached, whichever is earlier.
class const UntilActivity({
  /// List of activities to execute.
  required final pulumi.Input<List<dynamic>> activities,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// An expression that would evaluate to Boolean. The loop will continue until this expression evaluates to true
  required final pulumi.Input<Expression> expression,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Specifies the timeout for the activity to run. If there is no value specified, it takes the value of TimeSpan.FromDays(7) which is 1 week as default. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? timeout,

  /// Type of activity.
  /// Expected value is 'Until'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<UntilActivityActivitiesUnion>> get activitiesValue =>
      activities.toOutput().apply<List<UntilActivityActivitiesUnion>>(
        (items) => pulumi.decodeList<UntilActivityActivitiesUnion>(
          items,
          UntilActivityActivitiesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': activities,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'expression':
          pulumi.Input.mapInputValue<Expression, Map<String, dynamic>>(
            expression,
            (value) => value.toMap(),
          ),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'state': ?state,
      'timeout': ?timeout,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeObjectInput(
        map['expression'],
        Expression.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      timeout: pulumi.decodeOptionalInput(map['timeout'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class UntilActivityActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    UntilActivityActivitiesUnion item => item,
    AppendVariableActivity item =>
      UntilActivityActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      UntilActivityActivitiesUnionAsAzureDataExplorerCommandActivity(item),
    AzureFunctionActivity item =>
      UntilActivityActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      UntilActivityActivitiesUnionAsAzureMLBatchExecutionActivity(item),
    AzureMLExecutePipelineActivity item =>
      UntilActivityActivitiesUnionAsAzureMLExecutePipelineActivity(item),
    AzureMLUpdateResourceActivity item =>
      UntilActivityActivitiesUnionAsAzureMLUpdateResourceActivity(item),
    ControlActivity item => UntilActivityActivitiesUnionAsControlActivity(item),
    CopyActivity item => UntilActivityActivitiesUnionAsCopyActivity(item),
    CustomActivity item => UntilActivityActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      UntilActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(item),
    DatabricksJobActivity item =>
      UntilActivityActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      UntilActivityActivitiesUnionAsDatabricksNotebookActivity(item),
    DatabricksSparkJarActivity item =>
      UntilActivityActivitiesUnionAsDatabricksSparkJarActivity(item),
    DatabricksSparkPythonActivity item =>
      UntilActivityActivitiesUnionAsDatabricksSparkPythonActivity(item),
    DeleteActivity item => UntilActivityActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      UntilActivityActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      UntilActivityActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      UntilActivityActivitiesUnionAsExecuteSSISPackageActivity(item),
    ExecuteWranglingDataflowActivity item =>
      UntilActivityActivitiesUnionAsExecuteWranglingDataflowActivity(item),
    ExecutionActivity item => UntilActivityActivitiesUnionAsExecutionActivity(
      item,
    ),
    FailActivity item => UntilActivityActivitiesUnionAsFailActivity(item),
    FilterActivity item => UntilActivityActivitiesUnionAsFilterActivity(item),
    ForEachActivity item => UntilActivityActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item =>
      UntilActivityActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      UntilActivityActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      UntilActivityActivitiesUnionAsHDInsightMapReduceActivity(item),
    HDInsightPigActivity item =>
      UntilActivityActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      UntilActivityActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      UntilActivityActivitiesUnionAsHDInsightStreamingActivity(item),
    IfConditionActivity item =>
      UntilActivityActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item => UntilActivityActivitiesUnionAsLookupActivity(item),
    ScriptActivity item => UntilActivityActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item =>
      UntilActivityActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      UntilActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(item),
    SqlServerStoredProcedureActivity item =>
      UntilActivityActivitiesUnionAsSqlServerStoredProcedureActivity(item),
    SwitchActivity item => UntilActivityActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      UntilActivityActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item => UntilActivityActivitiesUnionAsUntilActivity(item),
    ValidationActivity item => UntilActivityActivitiesUnionAsValidationActivity(
      item,
    ),
    WaitActivity item => UntilActivityActivitiesUnionAsWaitActivity(item),
    WebActivity item => UntilActivityActivitiesUnionAsWebActivity(item),
    WebHookActivity item => UntilActivityActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(map, UntilActivityActivitiesUnion.fromMap),
    _ => throw FormatException('Invalid UntilActivityActivitiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' => UntilActivityActivitiesUnionAsAppendVariableActivity(
      AppendVariableActivity.fromMap(map),
    ),
    'AzureDataExplorerCommand' =>
      UntilActivityActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      UntilActivityActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      UntilActivityActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      UntilActivityActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      UntilActivityActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => UntilActivityActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => UntilActivityActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => UntilActivityActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      UntilActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' => UntilActivityActivitiesUnionAsDatabricksJobActivity(
      DatabricksJobActivity.fromMap(map),
    ),
    'DatabricksNotebook' =>
      UntilActivityActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      UntilActivityActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      UntilActivityActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => UntilActivityActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' => UntilActivityActivitiesUnionAsExecuteDataFlowActivity(
      ExecuteDataFlowActivity.fromMap(map),
    ),
    'ExecutePipeline' => UntilActivityActivitiesUnionAsExecutePipelineActivity(
      ExecutePipelineActivity.fromMap(map),
    ),
    'ExecuteSSISPackage' =>
      UntilActivityActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      UntilActivityActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => UntilActivityActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => UntilActivityActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => UntilActivityActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => UntilActivityActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' => UntilActivityActivitiesUnionAsGetMetadataActivity(
      GetMetadataActivity.fromMap(map),
    ),
    'HDInsightHive' => UntilActivityActivitiesUnionAsHDInsightHiveActivity(
      HDInsightHiveActivity.fromMap(map),
    ),
    'HDInsightMapReduce' =>
      UntilActivityActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' => UntilActivityActivitiesUnionAsHDInsightPigActivity(
      HDInsightPigActivity.fromMap(map),
    ),
    'HDInsightSpark' => UntilActivityActivitiesUnionAsHDInsightSparkActivity(
      HDInsightSparkActivity.fromMap(map),
    ),
    'HDInsightStreaming' =>
      UntilActivityActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' => UntilActivityActivitiesUnionAsIfConditionActivity(
      IfConditionActivity.fromMap(map),
    ),
    'Lookup' => UntilActivityActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => UntilActivityActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' => UntilActivityActivitiesUnionAsSetVariableActivity(
      SetVariableActivity.fromMap(map),
    ),
    'SparkJob' =>
      UntilActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      UntilActivityActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => UntilActivityActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' => UntilActivityActivitiesUnionAsSynapseNotebookActivity(
      SynapseNotebookActivity.fromMap(map),
    ),
    'Until' => UntilActivityActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' => UntilActivityActivitiesUnionAsValidationActivity(
      ValidationActivity.fromMap(map),
    ),
    'Wait' => UntilActivityActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => UntilActivityActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => UntilActivityActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown UntilActivityActivitiesUnion discriminator',
    ),
  };
}

final class const UntilActivityActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const UntilActivityActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const UntilActivityActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends UntilActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
