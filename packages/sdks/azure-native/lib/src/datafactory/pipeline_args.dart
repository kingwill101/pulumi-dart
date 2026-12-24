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
import 'parameter_specification.dart';
import 'pipeline_folder.dart';
import 'pipeline_policy.dart';
import 'script_activity.dart';
import 'set_variable_activity.dart';
import 'sql_server_stored_procedure_activity.dart';
import 'switch_activity.dart';
import 'synapse_notebook_activity.dart';
import 'synapse_spark_job_definition_activity.dart';
import 'until_activity.dart';
import 'validation_activity.dart';
import 'variable_specification.dart';
import 'wait_activity.dart';
import 'web_activity.dart';
import 'web_hook_activity.dart';

/// {@template pulumi_datafactory_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_datafactory_pipeline_args_doc}
class const PipelineArgs({
  /// List of activities in pipeline.
  final pulumi.Input<List<dynamic>?>? activities,

  /// List of tags that can be used for describing the Pipeline.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The max number of concurrent runs for the pipeline.
  final pulumi.Input<int?>? concurrency,

  /// The description of the pipeline.
  final pulumi.Input<String?>? description,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The folder that this Pipeline is in. If not specified, Pipeline will appear at the root level.
  final pulumi.Input<PipelineFolder?>? folder,

  /// List of parameters for pipeline.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The pipeline name.
  final pulumi.Input<String?>? pipelineName,

  /// Pipeline Policy.
  final pulumi.Input<PipelinePolicy?>? policy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Dimensions emitted by Pipeline.
  final pulumi.Input<dynamic>? runDimensions,

  /// List of variables for pipeline.
  final pulumi.Input<Map<String, VariableSpecification>?>? variables,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<PipelineArgsActivitiesUnion>?>? get activitiesValue =>
      activities?.toOutput().apply<List<PipelineArgsActivitiesUnion>?>(
        (value) => pulumi.decodeOptional<List<PipelineArgsActivitiesUnion>>(
          value,
          (items) => pulumi.decodeList<PipelineArgsActivitiesUnion>(
            items,
            PipelineArgsActivitiesUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': ?activities,
      'annotations': ?annotations,
      'concurrency': ?concurrency,
      'description': ?description,
      'factoryName': factoryName,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pipelineName': ?pipelineName,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PipelinePolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'runDimensions': ?runDimensions,
      'variables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, VariableSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            variables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  VariableSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptionalInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        PipelineFolder.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      pipelineName: pulumi.decodeOptionalInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PipelinePolicy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runDimensions: pulumi.decodeOptionalInput(
        map['runDimensions'],
        (value) => value,
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeObjectMap(value, VariableSpecification.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class PipelineArgsActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineArgsActivitiesUnion item => item,
    AppendVariableActivity item =>
      PipelineArgsActivitiesUnionAsAppendVariableActivity(item),
    AzureDataExplorerCommandActivity item =>
      PipelineArgsActivitiesUnionAsAzureDataExplorerCommandActivity(item),
    AzureFunctionActivity item =>
      PipelineArgsActivitiesUnionAsAzureFunctionActivity(item),
    AzureMLBatchExecutionActivity item =>
      PipelineArgsActivitiesUnionAsAzureMLBatchExecutionActivity(item),
    AzureMLExecutePipelineActivity item =>
      PipelineArgsActivitiesUnionAsAzureMLExecutePipelineActivity(item),
    AzureMLUpdateResourceActivity item =>
      PipelineArgsActivitiesUnionAsAzureMLUpdateResourceActivity(item),
    ControlActivity item => PipelineArgsActivitiesUnionAsControlActivity(item),
    CopyActivity item => PipelineArgsActivitiesUnionAsCopyActivity(item),
    CustomActivity item => PipelineArgsActivitiesUnionAsCustomActivity(item),
    DataLakeAnalyticsUSQLActivity item =>
      PipelineArgsActivitiesUnionAsDataLakeAnalyticsUSQLActivity(item),
    DatabricksJobActivity item =>
      PipelineArgsActivitiesUnionAsDatabricksJobActivity(item),
    DatabricksNotebookActivity item =>
      PipelineArgsActivitiesUnionAsDatabricksNotebookActivity(item),
    DatabricksSparkJarActivity item =>
      PipelineArgsActivitiesUnionAsDatabricksSparkJarActivity(item),
    DatabricksSparkPythonActivity item =>
      PipelineArgsActivitiesUnionAsDatabricksSparkPythonActivity(item),
    DeleteActivity item => PipelineArgsActivitiesUnionAsDeleteActivity(item),
    ExecuteDataFlowActivity item =>
      PipelineArgsActivitiesUnionAsExecuteDataFlowActivity(item),
    ExecutePipelineActivity item =>
      PipelineArgsActivitiesUnionAsExecutePipelineActivity(item),
    ExecuteSSISPackageActivity item =>
      PipelineArgsActivitiesUnionAsExecuteSSISPackageActivity(item),
    ExecuteWranglingDataflowActivity item =>
      PipelineArgsActivitiesUnionAsExecuteWranglingDataflowActivity(item),
    ExecutionActivity item => PipelineArgsActivitiesUnionAsExecutionActivity(
      item,
    ),
    FailActivity item => PipelineArgsActivitiesUnionAsFailActivity(item),
    FilterActivity item => PipelineArgsActivitiesUnionAsFilterActivity(item),
    ForEachActivity item => PipelineArgsActivitiesUnionAsForEachActivity(item),
    GetMetadataActivity item =>
      PipelineArgsActivitiesUnionAsGetMetadataActivity(item),
    HDInsightHiveActivity item =>
      PipelineArgsActivitiesUnionAsHDInsightHiveActivity(item),
    HDInsightMapReduceActivity item =>
      PipelineArgsActivitiesUnionAsHDInsightMapReduceActivity(item),
    HDInsightPigActivity item =>
      PipelineArgsActivitiesUnionAsHDInsightPigActivity(item),
    HDInsightSparkActivity item =>
      PipelineArgsActivitiesUnionAsHDInsightSparkActivity(item),
    HDInsightStreamingActivity item =>
      PipelineArgsActivitiesUnionAsHDInsightStreamingActivity(item),
    IfConditionActivity item =>
      PipelineArgsActivitiesUnionAsIfConditionActivity(item),
    LookupActivity item => PipelineArgsActivitiesUnionAsLookupActivity(item),
    ScriptActivity item => PipelineArgsActivitiesUnionAsScriptActivity(item),
    SetVariableActivity item =>
      PipelineArgsActivitiesUnionAsSetVariableActivity(item),
    SynapseSparkJobDefinitionActivity item =>
      PipelineArgsActivitiesUnionAsSynapseSparkJobDefinitionActivity(item),
    SqlServerStoredProcedureActivity item =>
      PipelineArgsActivitiesUnionAsSqlServerStoredProcedureActivity(item),
    SwitchActivity item => PipelineArgsActivitiesUnionAsSwitchActivity(item),
    SynapseNotebookActivity item =>
      PipelineArgsActivitiesUnionAsSynapseNotebookActivity(item),
    UntilActivity item => PipelineArgsActivitiesUnionAsUntilActivity(item),
    ValidationActivity item => PipelineArgsActivitiesUnionAsValidationActivity(
      item,
    ),
    WaitActivity item => PipelineArgsActivitiesUnionAsWaitActivity(item),
    WebActivity item => PipelineArgsActivitiesUnionAsWebActivity(item),
    WebHookActivity item => PipelineArgsActivitiesUnionAsWebHookActivity(item),
    Map map => pulumi.decodeObject(map, PipelineArgsActivitiesUnion.fromMap),
    _ => throw FormatException('Invalid PipelineArgsActivitiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' => PipelineArgsActivitiesUnionAsAppendVariableActivity(
      AppendVariableActivity.fromMap(map),
    ),
    'AzureDataExplorerCommand' =>
      PipelineArgsActivitiesUnionAsAzureDataExplorerCommandActivity(
        AzureDataExplorerCommandActivity.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      PipelineArgsActivitiesUnionAsAzureFunctionActivity(
        AzureFunctionActivity.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      PipelineArgsActivitiesUnionAsAzureMLBatchExecutionActivity(
        AzureMLBatchExecutionActivity.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      PipelineArgsActivitiesUnionAsAzureMLExecutePipelineActivity(
        AzureMLExecutePipelineActivity.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      PipelineArgsActivitiesUnionAsAzureMLUpdateResourceActivity(
        AzureMLUpdateResourceActivity.fromMap(map),
      ),
    'Container' => PipelineArgsActivitiesUnionAsControlActivity(
      ControlActivity.fromMap(map),
    ),
    'Copy' => PipelineArgsActivitiesUnionAsCopyActivity(
      CopyActivity.fromMap(map),
    ),
    'Custom' => PipelineArgsActivitiesUnionAsCustomActivity(
      CustomActivity.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      PipelineArgsActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
        DataLakeAnalyticsUSQLActivity.fromMap(map),
      ),
    'DatabricksJob' => PipelineArgsActivitiesUnionAsDatabricksJobActivity(
      DatabricksJobActivity.fromMap(map),
    ),
    'DatabricksNotebook' =>
      PipelineArgsActivitiesUnionAsDatabricksNotebookActivity(
        DatabricksNotebookActivity.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      PipelineArgsActivitiesUnionAsDatabricksSparkJarActivity(
        DatabricksSparkJarActivity.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      PipelineArgsActivitiesUnionAsDatabricksSparkPythonActivity(
        DatabricksSparkPythonActivity.fromMap(map),
      ),
    'Delete' => PipelineArgsActivitiesUnionAsDeleteActivity(
      DeleteActivity.fromMap(map),
    ),
    'ExecuteDataFlow' => PipelineArgsActivitiesUnionAsExecuteDataFlowActivity(
      ExecuteDataFlowActivity.fromMap(map),
    ),
    'ExecutePipeline' => PipelineArgsActivitiesUnionAsExecutePipelineActivity(
      ExecutePipelineActivity.fromMap(map),
    ),
    'ExecuteSSISPackage' =>
      PipelineArgsActivitiesUnionAsExecuteSSISPackageActivity(
        ExecuteSSISPackageActivity.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      PipelineArgsActivitiesUnionAsExecuteWranglingDataflowActivity(
        ExecuteWranglingDataflowActivity.fromMap(map),
      ),
    'Execution' => PipelineArgsActivitiesUnionAsExecutionActivity(
      ExecutionActivity.fromMap(map),
    ),
    'Fail' => PipelineArgsActivitiesUnionAsFailActivity(
      FailActivity.fromMap(map),
    ),
    'Filter' => PipelineArgsActivitiesUnionAsFilterActivity(
      FilterActivity.fromMap(map),
    ),
    'ForEach' => PipelineArgsActivitiesUnionAsForEachActivity(
      ForEachActivity.fromMap(map),
    ),
    'GetMetadata' => PipelineArgsActivitiesUnionAsGetMetadataActivity(
      GetMetadataActivity.fromMap(map),
    ),
    'HDInsightHive' => PipelineArgsActivitiesUnionAsHDInsightHiveActivity(
      HDInsightHiveActivity.fromMap(map),
    ),
    'HDInsightMapReduce' =>
      PipelineArgsActivitiesUnionAsHDInsightMapReduceActivity(
        HDInsightMapReduceActivity.fromMap(map),
      ),
    'HDInsightPig' => PipelineArgsActivitiesUnionAsHDInsightPigActivity(
      HDInsightPigActivity.fromMap(map),
    ),
    'HDInsightSpark' => PipelineArgsActivitiesUnionAsHDInsightSparkActivity(
      HDInsightSparkActivity.fromMap(map),
    ),
    'HDInsightStreaming' =>
      PipelineArgsActivitiesUnionAsHDInsightStreamingActivity(
        HDInsightStreamingActivity.fromMap(map),
      ),
    'IfCondition' => PipelineArgsActivitiesUnionAsIfConditionActivity(
      IfConditionActivity.fromMap(map),
    ),
    'Lookup' => PipelineArgsActivitiesUnionAsLookupActivity(
      LookupActivity.fromMap(map),
    ),
    'Script' => PipelineArgsActivitiesUnionAsScriptActivity(
      ScriptActivity.fromMap(map),
    ),
    'SetVariable' => PipelineArgsActivitiesUnionAsSetVariableActivity(
      SetVariableActivity.fromMap(map),
    ),
    'SparkJob' =>
      PipelineArgsActivitiesUnionAsSynapseSparkJobDefinitionActivity(
        SynapseSparkJobDefinitionActivity.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      PipelineArgsActivitiesUnionAsSqlServerStoredProcedureActivity(
        SqlServerStoredProcedureActivity.fromMap(map),
      ),
    'Switch' => PipelineArgsActivitiesUnionAsSwitchActivity(
      SwitchActivity.fromMap(map),
    ),
    'SynapseNotebook' => PipelineArgsActivitiesUnionAsSynapseNotebookActivity(
      SynapseNotebookActivity.fromMap(map),
    ),
    'Until' => PipelineArgsActivitiesUnionAsUntilActivity(
      UntilActivity.fromMap(map),
    ),
    'Validation' => PipelineArgsActivitiesUnionAsValidationActivity(
      ValidationActivity.fromMap(map),
    ),
    'Wait' => PipelineArgsActivitiesUnionAsWaitActivity(
      WaitActivity.fromMap(map),
    ),
    'WebActivity' => PipelineArgsActivitiesUnionAsWebActivity(
      WebActivity.fromMap(map),
    ),
    'WebHook' => PipelineArgsActivitiesUnionAsWebHookActivity(
      WebHookActivity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PipelineArgsActivitiesUnion discriminator',
    ),
  };
}

final class const PipelineArgsActivitiesUnionAsAppendVariableActivity(
  final AppendVariableActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsAzureDataExplorerCommandActivity(
  final AzureDataExplorerCommandActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsAzureFunctionActivity(
  final AzureFunctionActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsAzureMLBatchExecutionActivity(
  final AzureMLBatchExecutionActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsAzureMLExecutePipelineActivity(
  final AzureMLExecutePipelineActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsAzureMLUpdateResourceActivity(
  final AzureMLUpdateResourceActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsControlActivity(
  final ControlActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsCopyActivity(
  final CopyActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsCustomActivity(
  final CustomActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsDataLakeAnalyticsUSQLActivity(
  final DataLakeAnalyticsUSQLActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsDatabricksJobActivity(
  final DatabricksJobActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsDatabricksNotebookActivity(
  final DatabricksNotebookActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsDatabricksSparkJarActivity(
  final DatabricksSparkJarActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsDatabricksSparkPythonActivity(
  final DatabricksSparkPythonActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsDeleteActivity(
  final DeleteActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsExecuteDataFlowActivity(
  final ExecuteDataFlowActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsExecutePipelineActivity(
  final ExecutePipelineActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsExecuteSSISPackageActivity(
  final ExecuteSSISPackageActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsExecuteWranglingDataflowActivity(
  final ExecuteWranglingDataflowActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsExecutionActivity(
  final ExecutionActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsFailActivity(
  final FailActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsFilterActivity(
  final FilterActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsForEachActivity(
  final ForEachActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsGetMetadataActivity(
  final GetMetadataActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsHDInsightHiveActivity(
  final HDInsightHiveActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsHDInsightMapReduceActivity(
  final HDInsightMapReduceActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsHDInsightPigActivity(
  final HDInsightPigActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsHDInsightSparkActivity(
  final HDInsightSparkActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsHDInsightStreamingActivity(
  final HDInsightStreamingActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsIfConditionActivity(
  final IfConditionActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsLookupActivity(
  final LookupActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsScriptActivity(
  final ScriptActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsSetVariableActivity(
  final SetVariableActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsSynapseSparkJobDefinitionActivity(
  final SynapseSparkJobDefinitionActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsSqlServerStoredProcedureActivity(
  final SqlServerStoredProcedureActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const PipelineArgsActivitiesUnionAsSwitchActivity(
  final SwitchActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsSynapseNotebookActivity(
  final SynapseNotebookActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsUntilActivity(
  final UntilActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsValidationActivity(
  final ValidationActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsWaitActivity(
  final WaitActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsWebActivity(
  final WebActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const PipelineArgsActivitiesUnionAsWebHookActivity(
  final WebHookActivity value,
) extends PipelineArgsActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
