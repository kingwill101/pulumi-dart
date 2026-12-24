import 'package:pulumi/pulumi.dart' as pulumi;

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
import 'until_activity.dart';
import 'validation_activity.dart';
import 'wait_activity.dart';
import 'web_activity.dart';
import 'web_hook_activity.dart';

/// Switch cases with have a value and corresponding activities.
class const SwitchCase({
  /// List of activities to execute for satisfied case condition.
  final pulumi.Input<List<dynamic>?>? activities,

  /// Expected value that satisfies the expression result of the 'on' property.
  final pulumi.Input<String?>? value,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<SwitchCaseActivitiesUnion>?>? get activitiesValue =>
      activities?.toOutput().apply<List<SwitchCaseActivitiesUnion>?>(
        (value) => pulumi.decodeOptional<List<SwitchCaseActivitiesUnion>>(
          value,
          (items) => pulumi.decodeList<SwitchCaseActivitiesUnion>(
            items,
            SwitchCaseActivitiesUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'activities': ?activities, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptionalInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SwitchCaseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SwitchCaseActivitiesUnion item => item,
    AppendVariableActivity item =>
      SwitchCaseActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      SwitchCaseActivitiesUnionAsAzureDataExplorerCommandActivity(item),
    AzureFunctionActivity item =>
      SwitchCaseActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      SwitchCaseActivitiesUnionAsAzureMLBatchExecutionActivity(item),
    AzureMLExecutePipelineActivity item =>
      SwitchCaseActivitiesUnionAsAzureMLExecutePipelineActivity(item),
    AzureMLUpdateResourceActivity item =>
      SwitchCaseActivitiesUnionAsAzureMLUpdateResourceActivity(item),
    ControlActivity item => SwitchCaseActivitiesUnionAsControlActivity(item),
    CopyActivity item => SwitchCaseActivitiesUnionAsCopyActivity(item),
    CustomActivity item => SwitchCaseActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      SwitchCaseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(item),
    DatabricksJobActivity item =>
      SwitchCaseActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      SwitchCaseActivitiesUnionAsDatabricksNotebookActivity(item),
    DatabricksSparkJarActivity item =>
      SwitchCaseActivitiesUnionAsDatabricksSparkJarActivity(item),
    DatabricksSparkPythonActivity item =>
      SwitchCaseActivitiesUnionAsDatabricksSparkPythonActivity(item),
    DeleteActivity item => SwitchCaseActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      SwitchCaseActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      SwitchCaseActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      SwitchCaseActivitiesUnionAsExecuteSSISPackageActivity(item),
    ExecuteWranglingDataflowActivity item =>
      SwitchCaseActivitiesUnionAsExecuteWranglingDataflowActivity(item),
    ExecutionActivity item => SwitchCaseActivitiesUnionAsExecutionActivity(
      item,
    ),
    FailActivity item => SwitchCaseActivitiesUnionAsFailActivity(item),
    FilterActivity item => SwitchCaseActivitiesUnionAsFilterActivity(item),
    ForEachActivity item => SwitchCaseActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item => SwitchCaseActivitiesUnionAsGetMetadataActivity(
      item,
    ),
    HDInsightHiveActivity item =>
      SwitchCaseActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      SwitchCaseActivitiesUnionAsHDInsightMapReduceActivity(item),
    HDInsightPigActivity item =>
      SwitchCaseActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      SwitchCaseActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      SwitchCaseActivitiesUnionAsHDInsightStreamingActivity(item),
    IfConditionActivity item => SwitchCaseActivitiesUnionAsIfConditionActivity(
      item,
    ),
    LookupActivity item => SwitchCaseActivitiesUnionAsLookupActivity(item),
    ScriptActivity item => SwitchCaseActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item => SwitchCaseActivitiesUnionAsSetVariableActivity(
      item,
    ),
    SynapseSparkJobDefinitionActivity item =>
      SwitchCaseActivitiesUnionAsSynapseSparkJobDefinitionActivity(item),
    SqlServerStoredProcedureActivity item =>
      SwitchCaseActivitiesUnionAsSqlServerStoredProcedureActivity(item),
    SwitchActivity item => SwitchCaseActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      SwitchCaseActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item => SwitchCaseActivitiesUnionAsUntilActivity(item),
    ValidationActivity item => SwitchCaseActivitiesUnionAsValidationActivity(
      item,
    ),
    WaitActivity item => SwitchCaseActivitiesUnionAsWaitActivity(item),
    WebActivity item => SwitchCaseActivitiesUnionAsWebActivity(item),
    WebHookActivity item => SwitchCaseActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(map, SwitchCaseActivitiesUnion.fromMap),
    _ => throw FormatException('Invalid SwitchCaseActivitiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' => SwitchCaseActivitiesUnionAsAppendVariableActivity(
      AppendVariableActivity.fromMap(map),
    ),
    'AzureDataExplorerCommand' =>
      SwitchCaseActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' => SwitchCaseActivitiesUnionAsAzureFunctionActivity(
      AzureFunctionActivity.fromMap(map),
    ),
    'AzureMLBatchExecution' =>
      SwitchCaseActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      SwitchCaseActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      SwitchCaseActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => SwitchCaseActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => SwitchCaseActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => SwitchCaseActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      SwitchCaseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' => SwitchCaseActivitiesUnionAsDatabricksJobActivity(
      DatabricksJobActivity.fromMap(map),
    ),
    'DatabricksNotebook' =>
      SwitchCaseActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      SwitchCaseActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      SwitchCaseActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => SwitchCaseActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' => SwitchCaseActivitiesUnionAsExecuteDataFlowActivity(
      ExecuteDataFlowActivity.fromMap(map),
    ),
    'ExecutePipeline' => SwitchCaseActivitiesUnionAsExecutePipelineActivity(
      ExecutePipelineActivity.fromMap(map),
    ),
    'ExecuteSSISPackage' =>
      SwitchCaseActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      SwitchCaseActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => SwitchCaseActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => SwitchCaseActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => SwitchCaseActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => SwitchCaseActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' => SwitchCaseActivitiesUnionAsGetMetadataActivity(
      GetMetadataActivity.fromMap(map),
    ),
    'HDInsightHive' => SwitchCaseActivitiesUnionAsHDInsightHiveActivity(
      HDInsightHiveActivity.fromMap(map),
    ),
    'HDInsightMapReduce' =>
      SwitchCaseActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' => SwitchCaseActivitiesUnionAsHDInsightPigActivity(
      HDInsightPigActivity.fromMap(map),
    ),
    'HDInsightSpark' => SwitchCaseActivitiesUnionAsHDInsightSparkActivity(
      HDInsightSparkActivity.fromMap(map),
    ),
    'HDInsightStreaming' =>
      SwitchCaseActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' => SwitchCaseActivitiesUnionAsIfConditionActivity(
      IfConditionActivity.fromMap(map),
    ),
    'Lookup' => SwitchCaseActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => SwitchCaseActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' => SwitchCaseActivitiesUnionAsSetVariableActivity(
      SetVariableActivity.fromMap(map),
    ),
    'SparkJob' => SwitchCaseActivitiesUnionAsSynapseSparkJobDefinitionActivity(
      SynapseSparkJobDefinitionActivity.fromMap(map),
    ),
    'SqlServerStoredProcedure' =>
      SwitchCaseActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => SwitchCaseActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' => SwitchCaseActivitiesUnionAsSynapseNotebookActivity(
      SynapseNotebookActivity.fromMap(map),
    ),
    'Until' => SwitchCaseActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' => SwitchCaseActivitiesUnionAsValidationActivity(
      ValidationActivity.fromMap(map),
    ),
    'Wait' => SwitchCaseActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => SwitchCaseActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => SwitchCaseActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SwitchCaseActivitiesUnion discriminator',
    ),
  };
}

final class const SwitchCaseActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const SwitchCaseActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const SwitchCaseActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends SwitchCaseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
