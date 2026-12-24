import 'package:pulumi/pulumi.dart' as pulumi;

import 'append_variable_activity_response.dart';
import 'azure_data_explorer_command_activity_response.dart';
import 'azure_function_activity_response.dart';
import 'azure_mlbatch_execution_activity_response.dart';
import 'azure_mlexecute_pipeline_activity_response.dart';
import 'azure_mlupdate_resource_activity_response.dart';
import 'control_activity_response.dart';
import 'copy_activity_response.dart';
import 'custom_activity_response.dart';
import 'data_lake_analytics_usqlactivity_response.dart';
import 'databricks_job_activity_response.dart';
import 'databricks_notebook_activity_response.dart';
import 'databricks_spark_jar_activity_response.dart';
import 'databricks_spark_python_activity_response.dart';
import 'delete_activity_response.dart';
import 'execute_data_flow_activity_response.dart';
import 'execute_pipeline_activity_response.dart';
import 'execute_ssispackage_activity_response.dart';
import 'execute_wrangling_dataflow_activity_response.dart';
import 'execution_activity_response.dart';
import 'fail_activity_response.dart';
import 'filter_activity_response.dart';
import 'for_each_activity_response.dart';
import 'get_metadata_activity_response.dart';
import 'hdinsight_hive_activity_response.dart';
import 'hdinsight_map_reduce_activity_response.dart';
import 'hdinsight_pig_activity_response.dart';
import 'hdinsight_spark_activity_response.dart';
import 'hdinsight_streaming_activity_response.dart';
import 'if_condition_activity_response.dart';
import 'lookup_activity_response.dart';
import 'script_activity_response.dart';
import 'set_variable_activity_response.dart';
import 'sql_server_stored_procedure_activity_response.dart';
import 'switch_activity_response.dart';
import 'synapse_notebook_activity_response.dart';
import 'synapse_spark_job_definition_activity_response.dart';
import 'until_activity_response.dart';
import 'validation_activity_response.dart';
import 'wait_activity_response.dart';
import 'web_activity_response.dart';
import 'web_hook_activity_response.dart';

/// Switch cases with have a value and corresponding activities.
class const SwitchCaseResponse({
  /// List of activities to execute for satisfied case condition.
  final pulumi.Input<List<dynamic>?>? activities,

  /// Expected value that satisfies the expression result of the 'on' property.
  final pulumi.Input<String?>? value,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<SwitchCaseResponseActivitiesUnion>?>?
  get activitiesValue =>
      activities?.toOutput().apply<List<SwitchCaseResponseActivitiesUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<SwitchCaseResponseActivitiesUnion>>(
              value,
              (items) => pulumi.decodeList<SwitchCaseResponseActivitiesUnion>(
                items,
                SwitchCaseResponseActivitiesUnion.fromValue,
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
sealed class SwitchCaseResponseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SwitchCaseResponseActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAppendVariableActivityResponse(item),
    AzureDataExplorerCommandActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAzureFunctionActivityResponse(item),
    AzureMLBatchExecutionActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsControlActivityResponse(item),
    CopyActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsCopyActivityResponse(item),
    CustomActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsCustomActivityResponse(item),
    DataLakeAnalyticsUSQLActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDatabricksJobActivityResponse(item),
    DatabricksNotebookActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsDeleteActivityResponse(item),
    ExecuteDataFlowActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsExecuteDataFlowActivityResponse(item),
    ExecutePipelineActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsExecutePipelineActivityResponse(item),
    ExecuteSSISPackageActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsExecutionActivityResponse(item),
    FailActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsFailActivityResponse(item),
    FilterActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsFilterActivityResponse(item),
    ForEachActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsForEachActivityResponse(item),
    GetMetadataActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsGetMetadataActivityResponse(item),
    HDInsightHiveActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsHDInsightHiveActivityResponse(item),
    HDInsightMapReduceActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsHDInsightPigActivityResponse(item),
    HDInsightSparkActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsHDInsightSparkActivityResponse(item),
    HDInsightStreamingActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsIfConditionActivityResponse(item),
    LookupActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsLookupActivityResponse(item),
    ScriptActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsScriptActivityResponse(item),
    SetVariableActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsSetVariableActivityResponse(item),
    SynapseSparkJobDefinitionActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsSwitchActivityResponse(item),
    SynapseNotebookActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsSynapseNotebookActivityResponse(item),
    UntilActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsUntilActivityResponse(item),
    ValidationActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsValidationActivityResponse(item),
    WaitActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsWaitActivityResponse(item),
    WebActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsWebActivityResponse(item),
    WebHookActivityResponse item =>
      SwitchCaseResponseActivitiesUnionAsWebHookActivityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SwitchCaseResponseActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SwitchCaseResponseActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      SwitchCaseResponseActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      SwitchCaseResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      SwitchCaseResponseActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      SwitchCaseResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      SwitchCaseResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      SwitchCaseResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' => SwitchCaseResponseActivitiesUnionAsControlActivityResponse(
      ControlActivityResponse.fromMap(map),
    ),
    'Copy' => SwitchCaseResponseActivitiesUnionAsCopyActivityResponse(
      CopyActivityResponse.fromMap(map),
    ),
    'Custom' => SwitchCaseResponseActivitiesUnionAsCustomActivityResponse(
      CustomActivityResponse.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      SwitchCaseResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      SwitchCaseResponseActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      SwitchCaseResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      SwitchCaseResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      SwitchCaseResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' => SwitchCaseResponseActivitiesUnionAsDeleteActivityResponse(
      DeleteActivityResponse.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      SwitchCaseResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      SwitchCaseResponseActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      SwitchCaseResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      SwitchCaseResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' => SwitchCaseResponseActivitiesUnionAsExecutionActivityResponse(
      ExecutionActivityResponse.fromMap(map),
    ),
    'Fail' => SwitchCaseResponseActivitiesUnionAsFailActivityResponse(
      FailActivityResponse.fromMap(map),
    ),
    'Filter' => SwitchCaseResponseActivitiesUnionAsFilterActivityResponse(
      FilterActivityResponse.fromMap(map),
    ),
    'ForEach' => SwitchCaseResponseActivitiesUnionAsForEachActivityResponse(
      ForEachActivityResponse.fromMap(map),
    ),
    'GetMetadata' =>
      SwitchCaseResponseActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      SwitchCaseResponseActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      SwitchCaseResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      SwitchCaseResponseActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      SwitchCaseResponseActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      SwitchCaseResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      SwitchCaseResponseActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' => SwitchCaseResponseActivitiesUnionAsLookupActivityResponse(
      LookupActivityResponse.fromMap(map),
    ),
    'Script' => SwitchCaseResponseActivitiesUnionAsScriptActivityResponse(
      ScriptActivityResponse.fromMap(map),
    ),
    'SetVariable' =>
      SwitchCaseResponseActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      SwitchCaseResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      SwitchCaseResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' => SwitchCaseResponseActivitiesUnionAsSwitchActivityResponse(
      SwitchActivityResponse.fromMap(map),
    ),
    'SynapseNotebook' =>
      SwitchCaseResponseActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' => SwitchCaseResponseActivitiesUnionAsUntilActivityResponse(
      UntilActivityResponse.fromMap(map),
    ),
    'Validation' =>
      SwitchCaseResponseActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' => SwitchCaseResponseActivitiesUnionAsWaitActivityResponse(
      WaitActivityResponse.fromMap(map),
    ),
    'WebActivity' => SwitchCaseResponseActivitiesUnionAsWebActivityResponse(
      WebActivityResponse.fromMap(map),
    ),
    'WebHook' => SwitchCaseResponseActivitiesUnionAsWebHookActivityResponse(
      WebHookActivityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SwitchCaseResponseActivitiesUnion discriminator',
    ),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const SwitchCaseResponseActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const SwitchCaseResponseActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends SwitchCaseResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
