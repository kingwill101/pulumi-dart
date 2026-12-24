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
import 'until_activity.dart';
import 'user_property.dart';
import 'validation_activity.dart';
import 'wait_activity.dart';
import 'web_activity.dart';
import 'web_hook_activity.dart';

/// This activity is used for iterating over a collection and execute given activities.
class const ForEachActivity({
  /// List of activities to execute .
  required final pulumi.Input<List<dynamic>> activities,

  /// Batch count to be used for controlling the number of parallel execution (when isSequential is set to false).
  final pulumi.Input<int?>? batchCount,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Should the loop be executed in sequence or in parallel (max 50)
  final pulumi.Input<bool?>? isSequential,

  /// Collection to iterate.
  required final pulumi.Input<Expression> items,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'ForEach'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<ForEachActivityActivitiesUnion>> get activitiesValue =>
      activities.toOutput().apply<List<ForEachActivityActivitiesUnion>>(
        (items) => pulumi.decodeList<ForEachActivityActivitiesUnion>(
          items,
          ForEachActivityActivitiesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': activities,
      'batchCount': ?batchCount,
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
      'isSequential': ?isSequential,
      'items': pulumi.Input.mapInputValue<Expression, Map<String, dynamic>>(
        items,
        (value) => value.toMap(),
      ),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'state': ?state,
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
      batchCount: pulumi.decodeOptionalInput(
        map['batchCount'],
        pulumi.decodeInt,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isSequential: pulumi.decodeOptionalInput(
        map['isSequential'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeObjectInput(map['items'], Expression.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ForEachActivityActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForEachActivityActivitiesUnion item => item,
    AppendVariableActivity item =>
      ForEachActivityActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      ForEachActivityActivitiesUnionAsAzureDataExplorerCommandActivity(item),
    AzureFunctionActivity item =>
      ForEachActivityActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      ForEachActivityActivitiesUnionAsAzureMLBatchExecutionActivity(item),
    AzureMLExecutePipelineActivity item =>
      ForEachActivityActivitiesUnionAsAzureMLExecutePipelineActivity(item),
    AzureMLUpdateResourceActivity item =>
      ForEachActivityActivitiesUnionAsAzureMLUpdateResourceActivity(item),
    ControlActivity item => ForEachActivityActivitiesUnionAsControlActivity(
      item,
    ),
    CopyActivity item => ForEachActivityActivitiesUnionAsCopyActivity(item),
    CustomActivity item => ForEachActivityActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      ForEachActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(item),
    DatabricksJobActivity item =>
      ForEachActivityActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      ForEachActivityActivitiesUnionAsDatabricksNotebookActivity(item),
    DatabricksSparkJarActivity item =>
      ForEachActivityActivitiesUnionAsDatabricksSparkJarActivity(item),
    DatabricksSparkPythonActivity item =>
      ForEachActivityActivitiesUnionAsDatabricksSparkPythonActivity(item),
    DeleteActivity item => ForEachActivityActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      ForEachActivityActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      ForEachActivityActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      ForEachActivityActivitiesUnionAsExecuteSSISPackageActivity(item),
    ExecuteWranglingDataflowActivity item =>
      ForEachActivityActivitiesUnionAsExecuteWranglingDataflowActivity(item),
    ExecutionActivity item => ForEachActivityActivitiesUnionAsExecutionActivity(
      item,
    ),
    FailActivity item => ForEachActivityActivitiesUnionAsFailActivity(item),
    FilterActivity item => ForEachActivityActivitiesUnionAsFilterActivity(item),
    ForEachActivity item => ForEachActivityActivitiesUnionAsForEachActivity(
      item,
    ),
    GetMetadataActivity item =>
      ForEachActivityActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      ForEachActivityActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      ForEachActivityActivitiesUnionAsHDInsightMapReduceActivity(item),
    HDInsightPigActivity item =>
      ForEachActivityActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      ForEachActivityActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      ForEachActivityActivitiesUnionAsHDInsightStreamingActivity(item),
    IfConditionActivity item =>
      ForEachActivityActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item => ForEachActivityActivitiesUnionAsLookupActivity(item),
    ScriptActivity item => ForEachActivityActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item =>
      ForEachActivityActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      ForEachActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(item),
    SqlServerStoredProcedureActivity item =>
      ForEachActivityActivitiesUnionAsSqlServerStoredProcedureActivity(item),
    SwitchActivity item => ForEachActivityActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      ForEachActivityActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item => ForEachActivityActivitiesUnionAsUntilActivity(item),
    ValidationActivity item =>
      ForEachActivityActivitiesUnionAsValidationActivity(item),
    WaitActivity item => ForEachActivityActivitiesUnionAsWaitActivity(item),
    WebActivity item => ForEachActivityActivitiesUnionAsWebActivity(item),
    WebHookActivity item => ForEachActivityActivitiesUnionAsWebHookActivity(
      item,
    ),
    Map map => pulumi.decodeObject(map, ForEachActivityActivitiesUnion.fromMap),
    _ => throw FormatException('Invalid ForEachActivityActivitiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' => ForEachActivityActivitiesUnionAsAppendVariableActivity(
      AppendVariableActivity.fromMap(map),
    ),
    'AzureDataExplorerCommand' =>
      ForEachActivityActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      ForEachActivityActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      ForEachActivityActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      ForEachActivityActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      ForEachActivityActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => ForEachActivityActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => ForEachActivityActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => ForEachActivityActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      ForEachActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' => ForEachActivityActivitiesUnionAsDatabricksJobActivity(
      DatabricksJobActivity.fromMap(map),
    ),
    'DatabricksNotebook' =>
      ForEachActivityActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      ForEachActivityActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      ForEachActivityActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => ForEachActivityActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      ForEachActivityActivitiesUnionAsExecuteDataFlowActivity(
        ExecuteDataFlowActivity.fromMap(map),
      ),
    'ExecutePipeline' =>
      ForEachActivityActivitiesUnionAsExecutePipelineActivity(
        ExecutePipelineActivity.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      ForEachActivityActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      ForEachActivityActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => ForEachActivityActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => ForEachActivityActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => ForEachActivityActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => ForEachActivityActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' => ForEachActivityActivitiesUnionAsGetMetadataActivity(
      GetMetadataActivity.fromMap(map),
    ),
    'HDInsightHive' => ForEachActivityActivitiesUnionAsHDInsightHiveActivity(
      HDInsightHiveActivity.fromMap(map),
    ),
    'HDInsightMapReduce' =>
      ForEachActivityActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' => ForEachActivityActivitiesUnionAsHDInsightPigActivity(
      HDInsightPigActivity.fromMap(map),
    ),
    'HDInsightSpark' => ForEachActivityActivitiesUnionAsHDInsightSparkActivity(
      HDInsightSparkActivity.fromMap(map),
    ),
    'HDInsightStreaming' =>
      ForEachActivityActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' => ForEachActivityActivitiesUnionAsIfConditionActivity(
      IfConditionActivity.fromMap(map),
    ),
    'Lookup' => ForEachActivityActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => ForEachActivityActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' => ForEachActivityActivitiesUnionAsSetVariableActivity(
      SetVariableActivity.fromMap(map),
    ),
    'SparkJob' =>
      ForEachActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      ForEachActivityActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => ForEachActivityActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' =>
      ForEachActivityActivitiesUnionAsSynapseNotebookActivity(
        SynapseNotebookActivity.fromMap(map),
      ),
    'Until' => ForEachActivityActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' => ForEachActivityActivitiesUnionAsValidationActivity(
      ValidationActivity.fromMap(map),
    ),
    'Wait' => ForEachActivityActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => ForEachActivityActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => ForEachActivityActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ForEachActivityActivitiesUnion discriminator',
    ),
  };
}

final class const ForEachActivityActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const ForEachActivityActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const ForEachActivityActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends ForEachActivityActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
