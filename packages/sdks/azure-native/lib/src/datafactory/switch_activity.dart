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
import 'switch_case.dart';
import 'synapse_notebook_activity.dart';
import 'synapse_spark_job_definition_activity.dart';
import 'until_activity.dart';
import 'user_property.dart';
import 'validation_activity.dart';
import 'wait_activity.dart';
import 'web_activity.dart';
import 'web_hook_activity.dart';

/// This activity evaluates an expression and executes activities under the cases property that correspond to the expression evaluation expected in the equals property.
class const SwitchActivity({
  /// List of cases that correspond to expected values of the 'on' property. This is an optional property and if not provided, the activity will execute activities provided in defaultActivities.
  final pulumi.Input<List<SwitchCase>?>? cases,

  /// List of activities to execute if no case condition is satisfied. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? defaultActivities,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// An expression that would evaluate to a string or integer. This is used to determine the block of activities in cases that will be executed.
  required final pulumi.Input<Expression> on,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'Switch'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [defaultActivities].
  pulumi.Output<List<SwitchActivityDefaultActivitiesUnion>?>?
  get defaultActivitiesValue => defaultActivities
      ?.toOutput()
      .apply<List<SwitchActivityDefaultActivitiesUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<SwitchActivityDefaultActivitiesUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<SwitchActivityDefaultActivitiesUnion>(
                    items,
                    SwitchActivityDefaultActivitiesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cases':
          ?pulumi.Input.mapOptionalInputValue<
            List<SwitchCase>,
            List<Map<String, dynamic>>
          >(
            cases,
            (value) =>
                pulumi.Input.encodeList<SwitchCase, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultActivities': ?defaultActivities,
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
      'name': name,
      'on': pulumi.Input.mapInputValue<Expression, Map<String, dynamic>>(
        on,
        (value) => value.toMap(),
      ),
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
      cases: pulumi.decodeOptionalInput(
        map['cases'],
        (value) => pulumi.decodeObjectList(value, SwitchCase.fromMap),
      ),
      defaultActivities: pulumi.decodeOptionalInput(
        map['defaultActivities'],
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      on: pulumi.decodeObjectInput(map['on'], Expression.fromMap),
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
sealed class SwitchActivityDefaultActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SwitchActivityDefaultActivitiesUnion item => item,
    AppendVariableActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAzureDataExplorerCommandActivity(
        item,
      ),
    AzureFunctionActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLBatchExecutionActivity(item),
    AzureMLExecutePipelineActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLExecutePipelineActivity(
        item,
      ),
    AzureMLUpdateResourceActivity item =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLUpdateResourceActivity(item),
    ControlActivity item =>
      SwitchActivityDefaultActivitiesUnionAsControlActivity(item),
    CopyActivity item => SwitchActivityDefaultActivitiesUnionAsCopyActivity(
      item,
    ),
    CustomActivity item => SwitchActivityDefaultActivitiesUnionAsCustomActivity(
      item,
    ),
    DataLakeAnalyticsUSQLActivity item =>
      SwitchActivityDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivity(item),
    DatabricksJobActivity item =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksNotebookActivity(item),
    DatabricksSparkJarActivity item =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksSparkJarActivity(item),
    DatabricksSparkPythonActivity item =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksSparkPythonActivity(item),
    DeleteActivity item => SwitchActivityDefaultActivitiesUnionAsDeleteActivity(
      item,
    ),
    ExecuteDataFlowActivity item =>
      SwitchActivityDefaultActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      SwitchActivityDefaultActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      SwitchActivityDefaultActivitiesUnionAsExecuteSSISPackageActivity(item),
    ExecuteWranglingDataflowActivity item =>
      SwitchActivityDefaultActivitiesUnionAsExecuteWranglingDataflowActivity(
        item,
      ),
    ExecutionActivity item =>
      SwitchActivityDefaultActivitiesUnionAsExecutionActivity(item),
    FailActivity item => SwitchActivityDefaultActivitiesUnionAsFailActivity(
      item,
    ),
    FilterActivity item => SwitchActivityDefaultActivitiesUnionAsFilterActivity(
      item,
    ),
    ForEachActivity item =>
      SwitchActivityDefaultActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item =>
      SwitchActivityDefaultActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightMapReduceActivity(item),
    HDInsightPigActivity item =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightStreamingActivity(item),
    IfConditionActivity item =>
      SwitchActivityDefaultActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item => SwitchActivityDefaultActivitiesUnionAsLookupActivity(
      item,
    ),
    ScriptActivity item => SwitchActivityDefaultActivitiesUnionAsScriptActivity(
      item,
    ),
    SetVariableActivity item =>
      SwitchActivityDefaultActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      SwitchActivityDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        item,
      ),
    SqlServerStoredProcedureActivity item =>
      SwitchActivityDefaultActivitiesUnionAsSqlServerStoredProcedureActivity(
        item,
      ),
    SwitchActivity item => SwitchActivityDefaultActivitiesUnionAsSwitchActivity(
      item,
    ),
    SynapseNotebookActivity item =>
      SwitchActivityDefaultActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item => SwitchActivityDefaultActivitiesUnionAsUntilActivity(
      item,
    ),
    ValidationActivity item =>
      SwitchActivityDefaultActivitiesUnionAsValidationActivity(item),
    WaitActivity item => SwitchActivityDefaultActivitiesUnionAsWaitActivity(
      item,
    ),
    WebActivity item => SwitchActivityDefaultActivitiesUnionAsWebActivity(item),
    WebHookActivity item =>
      SwitchActivityDefaultActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(
      map,
      SwitchActivityDefaultActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SwitchActivityDefaultActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      SwitchActivityDefaultActivitiesUnionAsAppendVariableActivity(
        AppendVariableActivity.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      SwitchActivityDefaultActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      SwitchActivityDefaultActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      SwitchActivityDefaultActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => SwitchActivityDefaultActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => SwitchActivityDefaultActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => SwitchActivityDefaultActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      SwitchActivityDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksJobActivity(
        DatabricksJobActivity.fromMap(map),
      ),
    'DatabricksNotebook' =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      SwitchActivityDefaultActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => SwitchActivityDefaultActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      SwitchActivityDefaultActivitiesUnionAsExecuteDataFlowActivity(
        ExecuteDataFlowActivity.fromMap(map),
      ),
    'ExecutePipeline' =>
      SwitchActivityDefaultActivitiesUnionAsExecutePipelineActivity(
        ExecutePipelineActivity.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      SwitchActivityDefaultActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      SwitchActivityDefaultActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => SwitchActivityDefaultActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => SwitchActivityDefaultActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => SwitchActivityDefaultActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => SwitchActivityDefaultActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' => SwitchActivityDefaultActivitiesUnionAsGetMetadataActivity(
      GetMetadataActivity.fromMap(map),
    ),
    'HDInsightHive' =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightHiveActivity(
        HDInsightHiveActivity.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightPigActivity(
        HDInsightPigActivity.fromMap(map),
      ),
    'HDInsightSpark' =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightSparkActivity(
        HDInsightSparkActivity.fromMap(map),
      ),
    'HDInsightStreaming' =>
      SwitchActivityDefaultActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' => SwitchActivityDefaultActivitiesUnionAsIfConditionActivity(
      IfConditionActivity.fromMap(map),
    ),
    'Lookup' => SwitchActivityDefaultActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => SwitchActivityDefaultActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' => SwitchActivityDefaultActivitiesUnionAsSetVariableActivity(
      SetVariableActivity.fromMap(map),
    ),
    'SparkJob' =>
      SwitchActivityDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      SwitchActivityDefaultActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => SwitchActivityDefaultActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' =>
      SwitchActivityDefaultActivitiesUnionAsSynapseNotebookActivity(
        SynapseNotebookActivity.fromMap(map),
      ),
    'Until' => SwitchActivityDefaultActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' => SwitchActivityDefaultActivitiesUnionAsValidationActivity(
      ValidationActivity.fromMap(map),
    ),
    'Wait' => SwitchActivityDefaultActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => SwitchActivityDefaultActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => SwitchActivityDefaultActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SwitchActivityDefaultActivitiesUnion discriminator',
    ),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const SwitchActivityDefaultActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const SwitchActivityDefaultActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends SwitchActivityDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
