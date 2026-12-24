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

/// This activity evaluates a boolean expression and executes either the activities under the ifTrueActivities property or the ifFalseActivities property depending on the result of the expression.
class const IfConditionActivity({
  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// An expression that would evaluate to Boolean. This is used to determine the block of activities (ifTrueActivities or ifFalseActivities) that will be executed.
  required final pulumi.Input<Expression> expression,

  /// List of activities to execute if expression is evaluated to false. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? ifFalseActivities,

  /// List of activities to execute if expression is evaluated to true. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? ifTrueActivities,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'IfCondition'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [ifFalseActivities].
  pulumi.Output<List<IfConditionActivityIfFalseActivitiesUnion>?>?
  get ifFalseActivitiesValue => ifFalseActivities
      ?.toOutput()
      .apply<List<IfConditionActivityIfFalseActivitiesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<IfConditionActivityIfFalseActivitiesUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<IfConditionActivityIfFalseActivitiesUnion>(
                    items,
                    IfConditionActivityIfFalseActivitiesUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [ifTrueActivities].
  pulumi.Output<List<IfConditionActivityIfTrueActivitiesUnion>?>?
  get ifTrueActivitiesValue => ifTrueActivities
      ?.toOutput()
      .apply<List<IfConditionActivityIfTrueActivitiesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<IfConditionActivityIfTrueActivitiesUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<IfConditionActivityIfTrueActivitiesUnion>(
                    items,
                    IfConditionActivityIfTrueActivitiesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'ifFalseActivities': ?ifFalseActivities,
      'ifTrueActivities': ?ifTrueActivities,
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
      ifFalseActivities: pulumi.decodeOptionalInput(
        map['ifFalseActivities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      ifTrueActivities: pulumi.decodeOptionalInput(
        map['ifTrueActivities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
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
sealed class IfConditionActivityIfFalseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IfConditionActivityIfFalseActivitiesUnion item => item,
    AppendVariableActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureDataExplorerCommandActivity(
        item,
      ),
    AzureFunctionActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLBatchExecutionActivity(
        item,
      ),
    AzureMLExecutePipelineActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLExecutePipelineActivity(
        item,
      ),
    AzureMLUpdateResourceActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLUpdateResourceActivity(
        item,
      ),
    ControlActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsControlActivity(item),
    CopyActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsCopyActivity(item),
    CustomActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        item,
      ),
    DatabricksJobActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksNotebookActivity(
        item,
      ),
    DatabricksSparkJarActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkJarActivity(
        item,
      ),
    DatabricksSparkPythonActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkPythonActivity(
        item,
      ),
    DeleteActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteSSISPackageActivity(
        item,
      ),
    ExecuteWranglingDataflowActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteWranglingDataflowActivity(
        item,
      ),
    ExecutionActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsExecutionActivity(item),
    FailActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsFailActivity(item),
    FilterActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsFilterActivity(item),
    ForEachActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightMapReduceActivity(
        item,
      ),
    HDInsightPigActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightStreamingActivity(
        item,
      ),
    IfConditionActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsLookupActivity(item),
    ScriptActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        item,
      ),
    SqlServerStoredProcedureActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsSqlServerStoredProcedureActivity(
        item,
      ),
    SwitchActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsUntilActivity(item),
    ValidationActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsValidationActivity(item),
    WaitActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsWaitActivity(item),
    WebActivity item => IfConditionActivityIfFalseActivitiesUnionAsWebActivity(
      item,
    ),
    WebHookActivity item =>
      IfConditionActivityIfFalseActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(
      map,
      IfConditionActivityIfFalseActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IfConditionActivityIfFalseActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      IfConditionActivityIfFalseActivitiesUnionAsAppendVariableActivity(
        AppendVariableActivity.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      IfConditionActivityIfFalseActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => IfConditionActivityIfFalseActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => IfConditionActivityIfFalseActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => IfConditionActivityIfFalseActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      IfConditionActivityIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksJobActivity(
        DatabricksJobActivity.fromMap(map),
      ),
    'DatabricksNotebook' =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => IfConditionActivityIfFalseActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteDataFlowActivity(
        ExecuteDataFlowActivity.fromMap(map),
      ),
    'ExecutePipeline' =>
      IfConditionActivityIfFalseActivitiesUnionAsExecutePipelineActivity(
        ExecutePipelineActivity.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      IfConditionActivityIfFalseActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => IfConditionActivityIfFalseActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => IfConditionActivityIfFalseActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => IfConditionActivityIfFalseActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => IfConditionActivityIfFalseActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' =>
      IfConditionActivityIfFalseActivitiesUnionAsGetMetadataActivity(
        GetMetadataActivity.fromMap(map),
      ),
    'HDInsightHive' =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightHiveActivity(
        HDInsightHiveActivity.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightPigActivity(
        HDInsightPigActivity.fromMap(map),
      ),
    'HDInsightSpark' =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightSparkActivity(
        HDInsightSparkActivity.fromMap(map),
      ),
    'HDInsightStreaming' =>
      IfConditionActivityIfFalseActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' =>
      IfConditionActivityIfFalseActivitiesUnionAsIfConditionActivity(
        IfConditionActivity.fromMap(map),
      ),
    'Lookup' => IfConditionActivityIfFalseActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => IfConditionActivityIfFalseActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' =>
      IfConditionActivityIfFalseActivitiesUnionAsSetVariableActivity(
        SetVariableActivity.fromMap(map),
      ),
    'SparkJob' =>
      IfConditionActivityIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      IfConditionActivityIfFalseActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => IfConditionActivityIfFalseActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' =>
      IfConditionActivityIfFalseActivitiesUnionAsSynapseNotebookActivity(
        SynapseNotebookActivity.fromMap(map),
      ),
    'Until' => IfConditionActivityIfFalseActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' =>
      IfConditionActivityIfFalseActivitiesUnionAsValidationActivity(
        ValidationActivity.fromMap(map),
      ),
    'Wait' => IfConditionActivityIfFalseActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => IfConditionActivityIfFalseActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => IfConditionActivityIfFalseActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown IfConditionActivityIfFalseActivitiesUnion discriminator',
    ),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfFalseActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const IfConditionActivityIfFalseActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends IfConditionActivityIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class IfConditionActivityIfTrueActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IfConditionActivityIfTrueActivitiesUnion item => item,
    AppendVariableActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureDataExplorerCommandActivity(
        item,
      ),
    AzureFunctionActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLBatchExecutionActivity(
        item,
      ),
    AzureMLExecutePipelineActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLExecutePipelineActivity(
        item,
      ),
    AzureMLUpdateResourceActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLUpdateResourceActivity(
        item,
      ),
    ControlActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsControlActivity(item),
    CopyActivity item => IfConditionActivityIfTrueActivitiesUnionAsCopyActivity(
      item,
    ),
    CustomActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        item,
      ),
    DatabricksJobActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksNotebookActivity(
        item,
      ),
    DatabricksSparkJarActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkJarActivity(
        item,
      ),
    DatabricksSparkPythonActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkPythonActivity(
        item,
      ),
    DeleteActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteSSISPackageActivity(
        item,
      ),
    ExecuteWranglingDataflowActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteWranglingDataflowActivity(
        item,
      ),
    ExecutionActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsExecutionActivity(item),
    FailActivity item => IfConditionActivityIfTrueActivitiesUnionAsFailActivity(
      item,
    ),
    FilterActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsFilterActivity(item),
    ForEachActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightMapReduceActivity(
        item,
      ),
    HDInsightPigActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightStreamingActivity(
        item,
      ),
    IfConditionActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsLookupActivity(item),
    ScriptActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        item,
      ),
    SqlServerStoredProcedureActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsSqlServerStoredProcedureActivity(
        item,
      ),
    SwitchActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsUntilActivity(item),
    ValidationActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsValidationActivity(item),
    WaitActivity item => IfConditionActivityIfTrueActivitiesUnionAsWaitActivity(
      item,
    ),
    WebActivity item => IfConditionActivityIfTrueActivitiesUnionAsWebActivity(
      item,
    ),
    WebHookActivity item =>
      IfConditionActivityIfTrueActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(
      map,
      IfConditionActivityIfTrueActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IfConditionActivityIfTrueActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      IfConditionActivityIfTrueActivitiesUnionAsAppendVariableActivity(
        AppendVariableActivity.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      IfConditionActivityIfTrueActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => IfConditionActivityIfTrueActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => IfConditionActivityIfTrueActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => IfConditionActivityIfTrueActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      IfConditionActivityIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksJobActivity(
        DatabricksJobActivity.fromMap(map),
      ),
    'DatabricksNotebook' =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => IfConditionActivityIfTrueActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteDataFlowActivity(
        ExecuteDataFlowActivity.fromMap(map),
      ),
    'ExecutePipeline' =>
      IfConditionActivityIfTrueActivitiesUnionAsExecutePipelineActivity(
        ExecutePipelineActivity.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      IfConditionActivityIfTrueActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => IfConditionActivityIfTrueActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => IfConditionActivityIfTrueActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => IfConditionActivityIfTrueActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => IfConditionActivityIfTrueActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' =>
      IfConditionActivityIfTrueActivitiesUnionAsGetMetadataActivity(
        GetMetadataActivity.fromMap(map),
      ),
    'HDInsightHive' =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightHiveActivity(
        HDInsightHiveActivity.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightPigActivity(
        HDInsightPigActivity.fromMap(map),
      ),
    'HDInsightSpark' =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightSparkActivity(
        HDInsightSparkActivity.fromMap(map),
      ),
    'HDInsightStreaming' =>
      IfConditionActivityIfTrueActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' =>
      IfConditionActivityIfTrueActivitiesUnionAsIfConditionActivity(
        IfConditionActivity.fromMap(map),
      ),
    'Lookup' => IfConditionActivityIfTrueActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => IfConditionActivityIfTrueActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' =>
      IfConditionActivityIfTrueActivitiesUnionAsSetVariableActivity(
        SetVariableActivity.fromMap(map),
      ),
    'SparkJob' =>
      IfConditionActivityIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      IfConditionActivityIfTrueActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => IfConditionActivityIfTrueActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' =>
      IfConditionActivityIfTrueActivitiesUnionAsSynapseNotebookActivity(
        SynapseNotebookActivity.fromMap(map),
      ),
    'Until' => IfConditionActivityIfTrueActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' =>
      IfConditionActivityIfTrueActivitiesUnionAsValidationActivity(
        ValidationActivity.fromMap(map),
      ),
    'Wait' => IfConditionActivityIfTrueActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => IfConditionActivityIfTrueActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => IfConditionActivityIfTrueActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown IfConditionActivityIfTrueActivitiesUnion discriminator',
    ),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const IfConditionActivityIfTrueActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const IfConditionActivityIfTrueActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends IfConditionActivityIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
