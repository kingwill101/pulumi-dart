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
import 'user_property_response.dart';
import 'validation_activity_response.dart';
import 'wait_activity_response.dart';
import 'web_activity_response.dart';
import 'web_hook_activity_response.dart';

/// This activity executes inner activities until the specified boolean expression results to true or timeout is reached, whichever is earlier.
class const UntilActivityResponse({
  /// List of activities to execute.
  required final pulumi.Input<List<dynamic>> activities,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// An expression that would evaluate to Boolean. The loop will continue until this expression evaluates to true
  required final pulumi.Input<ExpressionResponse> expression,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Specifies the timeout for the activity to run. If there is no value specified, it takes the value of TimeSpan.FromDays(7) which is 1 week as default. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? timeout,

  /// Type of activity.
  /// Expected value is 'Until'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [activities].
  pulumi.Output<List<UntilActivityResponseActivitiesUnion>>
  get activitiesValue =>
      activities.toOutput().apply<List<UntilActivityResponseActivitiesUnion>>(
        (items) => pulumi.decodeList<UntilActivityResponseActivitiesUnion>(
          items,
          UntilActivityResponseActivitiesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': activities,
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
      'expression':
          pulumi.Input.mapInputValue<ExpressionResponse, Map<String, dynamic>>(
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
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeObjectInput(
        map['expression'],
        ExpressionResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class UntilActivityResponseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    UntilActivityResponseActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
        item,
      ),
    AzureDataExplorerCommandActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(item),
    AzureMLBatchExecutionActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsControlActivityResponse(item),
    CopyActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsCopyActivityResponse(item),
    CustomActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsCustomActivityResponse(item),
    DataLakeAnalyticsUSQLActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(item),
    DatabricksNotebookActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsDeleteActivityResponse(item),
    ExecuteDataFlowActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
        item,
      ),
    ExecutePipelineActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
        item,
      ),
    ExecuteSSISPackageActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsExecutionActivityResponse(item),
    FailActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsFailActivityResponse(item),
    FilterActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsFilterActivityResponse(item),
    ForEachActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsForEachActivityResponse(item),
    GetMetadataActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsGetMetadataActivityResponse(item),
    HDInsightHiveActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(item),
    HDInsightMapReduceActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(item),
    HDInsightSparkActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
        item,
      ),
    HDInsightStreamingActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsIfConditionActivityResponse(item),
    LookupActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsLookupActivityResponse(item),
    ScriptActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsScriptActivityResponse(item),
    SetVariableActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsSetVariableActivityResponse(item),
    SynapseSparkJobDefinitionActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsSwitchActivityResponse(item),
    SynapseNotebookActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
        item,
      ),
    UntilActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsUntilActivityResponse(item),
    ValidationActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsValidationActivityResponse(item),
    WaitActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsWaitActivityResponse(item),
    WebActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsWebActivityResponse(item),
    WebHookActivityResponse item =>
      UntilActivityResponseActivitiesUnionAsWebHookActivityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      UntilActivityResponseActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid UntilActivityResponseActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      UntilActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      UntilActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      UntilActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      UntilActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      UntilActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      UntilActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' =>
      UntilActivityResponseActivitiesUnionAsControlActivityResponse(
        ControlActivityResponse.fromMap(map),
      ),
    'Copy' => UntilActivityResponseActivitiesUnionAsCopyActivityResponse(
      CopyActivityResponse.fromMap(map),
    ),
    'Custom' => UntilActivityResponseActivitiesUnionAsCustomActivityResponse(
      CustomActivityResponse.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      UntilActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      UntilActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      UntilActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      UntilActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      UntilActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' => UntilActivityResponseActivitiesUnionAsDeleteActivityResponse(
      DeleteActivityResponse.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      UntilActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      UntilActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      UntilActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      UntilActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' =>
      UntilActivityResponseActivitiesUnionAsExecutionActivityResponse(
        ExecutionActivityResponse.fromMap(map),
      ),
    'Fail' => UntilActivityResponseActivitiesUnionAsFailActivityResponse(
      FailActivityResponse.fromMap(map),
    ),
    'Filter' => UntilActivityResponseActivitiesUnionAsFilterActivityResponse(
      FilterActivityResponse.fromMap(map),
    ),
    'ForEach' => UntilActivityResponseActivitiesUnionAsForEachActivityResponse(
      ForEachActivityResponse.fromMap(map),
    ),
    'GetMetadata' =>
      UntilActivityResponseActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      UntilActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      UntilActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      UntilActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      UntilActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      UntilActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      UntilActivityResponseActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' => UntilActivityResponseActivitiesUnionAsLookupActivityResponse(
      LookupActivityResponse.fromMap(map),
    ),
    'Script' => UntilActivityResponseActivitiesUnionAsScriptActivityResponse(
      ScriptActivityResponse.fromMap(map),
    ),
    'SetVariable' =>
      UntilActivityResponseActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      UntilActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      UntilActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' => UntilActivityResponseActivitiesUnionAsSwitchActivityResponse(
      SwitchActivityResponse.fromMap(map),
    ),
    'SynapseNotebook' =>
      UntilActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' => UntilActivityResponseActivitiesUnionAsUntilActivityResponse(
      UntilActivityResponse.fromMap(map),
    ),
    'Validation' =>
      UntilActivityResponseActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' => UntilActivityResponseActivitiesUnionAsWaitActivityResponse(
      WaitActivityResponse.fromMap(map),
    ),
    'WebActivity' => UntilActivityResponseActivitiesUnionAsWebActivityResponse(
      WebActivityResponse.fromMap(map),
    ),
    'WebHook' => UntilActivityResponseActivitiesUnionAsWebHookActivityResponse(
      WebHookActivityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown UntilActivityResponseActivitiesUnion discriminator',
    ),
  };
}

final class const UntilActivityResponseActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const UntilActivityResponseActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const UntilActivityResponseActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends UntilActivityResponseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
