import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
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
import 'expression_response.dart';
import 'fail_activity_response.dart';
import 'filter_activity_response.dart';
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
import 'user_property_response.dart';
import 'validation_activity_response.dart';
import 'wait_activity_response.dart';
import 'web_activity_response.dart';
import 'web_hook_activity_response.dart';

/// This activity is used for iterating over a collection and execute given activities.
class const ForEachActivityResponse({
  /// List of activities to execute .
  required final pulumi.Input<List<dynamic>> activities,

  /// Batch count to be used for controlling the number of parallel execution (when isSequential is set to false).
  final pulumi.Input<int?>? batchCount,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Should the loop be executed in sequence or in parallel (max 50)
  final pulumi.Input<bool?>? isSequential,

  /// Collection to iterate.
  required final pulumi.Input<ExpressionResponse> items,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'ForEach'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<ForEachActivityResponseActivitiesUnion>>
  get activitiesValue =>
      activities.toOutput().apply<List<ForEachActivityResponseActivitiesUnion>>(
        (items) => pulumi.decodeList<ForEachActivityResponseActivitiesUnion>(
          items,
          ForEachActivityResponseActivitiesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': activities,
      'batchCount': ?batchCount,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'isSequential': ?isSequential,
      'items':
          pulumi.Input.mapInputValue<ExpressionResponse, Map<String, dynamic>>(
            items,
            (value) => value.toMap(),
          ),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'state': ?state,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isSequential: pulumi.decodeOptionalInput(
        map['isSequential'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeObjectInput(map['items'], ExpressionResponse.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ForEachActivityResponseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForEachActivityResponseActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
        item,
      ),
    AzureDataExplorerCommandActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(
        item,
      ),
    AzureMLBatchExecutionActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsControlActivityResponse(item),
    CopyActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsCopyActivityResponse(item),
    CustomActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsCustomActivityResponse(item),
    DataLakeAnalyticsUSQLActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(
        item,
      ),
    DatabricksNotebookActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsDeleteActivityResponse(item),
    ExecuteDataFlowActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
        item,
      ),
    ExecutePipelineActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
        item,
      ),
    ExecuteSSISPackageActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsExecutionActivityResponse(item),
    FailActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsFailActivityResponse(item),
    FilterActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsFilterActivityResponse(item),
    ForEachActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsForEachActivityResponse(item),
    GetMetadataActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsGetMetadataActivityResponse(item),
    HDInsightHiveActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(
        item,
      ),
    HDInsightMapReduceActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(
        item,
      ),
    HDInsightSparkActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
        item,
      ),
    HDInsightStreamingActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsIfConditionActivityResponse(item),
    LookupActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsLookupActivityResponse(item),
    ScriptActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsScriptActivityResponse(item),
    SetVariableActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsSetVariableActivityResponse(item),
    SynapseSparkJobDefinitionActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsSwitchActivityResponse(item),
    SynapseNotebookActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
        item,
      ),
    UntilActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsUntilActivityResponse(item),
    ValidationActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsValidationActivityResponse(item),
    WaitActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsWaitActivityResponse(item),
    WebActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsWebActivityResponse(item),
    WebHookActivityResponse item =>
      ForEachActivityResponseActivitiesUnionAsWebHookActivityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ForEachActivityResponseActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForEachActivityResponseActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      ForEachActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      ForEachActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      ForEachActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      ForEachActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      ForEachActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      ForEachActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' =>
      ForEachActivityResponseActivitiesUnionAsControlActivityResponse(
        ControlActivityResponse.fromMap(map),
      ),
    'Copy' => ForEachActivityResponseActivitiesUnionAsCopyActivityResponse(
      CopyActivityResponse.fromMap(map),
    ),
    'Custom' => ForEachActivityResponseActivitiesUnionAsCustomActivityResponse(
      CustomActivityResponse.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      ForEachActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      ForEachActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      ForEachActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      ForEachActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      ForEachActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' => ForEachActivityResponseActivitiesUnionAsDeleteActivityResponse(
      DeleteActivityResponse.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      ForEachActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      ForEachActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      ForEachActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      ForEachActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' =>
      ForEachActivityResponseActivitiesUnionAsExecutionActivityResponse(
        ExecutionActivityResponse.fromMap(map),
      ),
    'Fail' => ForEachActivityResponseActivitiesUnionAsFailActivityResponse(
      FailActivityResponse.fromMap(map),
    ),
    'Filter' => ForEachActivityResponseActivitiesUnionAsFilterActivityResponse(
      FilterActivityResponse.fromMap(map),
    ),
    'ForEach' =>
      ForEachActivityResponseActivitiesUnionAsForEachActivityResponse(
        ForEachActivityResponse.fromMap(map),
      ),
    'GetMetadata' =>
      ForEachActivityResponseActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      ForEachActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      ForEachActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      ForEachActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      ForEachActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      ForEachActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      ForEachActivityResponseActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' => ForEachActivityResponseActivitiesUnionAsLookupActivityResponse(
      LookupActivityResponse.fromMap(map),
    ),
    'Script' => ForEachActivityResponseActivitiesUnionAsScriptActivityResponse(
      ScriptActivityResponse.fromMap(map),
    ),
    'SetVariable' =>
      ForEachActivityResponseActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      ForEachActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      ForEachActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' => ForEachActivityResponseActivitiesUnionAsSwitchActivityResponse(
      SwitchActivityResponse.fromMap(map),
    ),
    'SynapseNotebook' =>
      ForEachActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' => ForEachActivityResponseActivitiesUnionAsUntilActivityResponse(
      UntilActivityResponse.fromMap(map),
    ),
    'Validation' =>
      ForEachActivityResponseActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' => ForEachActivityResponseActivitiesUnionAsWaitActivityResponse(
      WaitActivityResponse.fromMap(map),
    ),
    'WebActivity' =>
      ForEachActivityResponseActivitiesUnionAsWebActivityResponse(
        WebActivityResponse.fromMap(map),
      ),
    'WebHook' =>
      ForEachActivityResponseActivitiesUnionAsWebHookActivityResponse(
        WebHookActivityResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForEachActivityResponseActivitiesUnion discriminator',
    ),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const ForEachActivityResponseActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const ForEachActivityResponseActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends ForEachActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
