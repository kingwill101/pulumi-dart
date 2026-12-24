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
import 'switch_case_response.dart';
import 'synapse_notebook_activity_response.dart';
import 'synapse_spark_job_definition_activity_response.dart';
import 'until_activity_response.dart';
import 'user_property_response.dart';
import 'validation_activity_response.dart';
import 'wait_activity_response.dart';
import 'web_activity_response.dart';
import 'web_hook_activity_response.dart';

/// This activity evaluates an expression and executes activities under the cases property that correspond to the expression evaluation expected in the equals property.
class const SwitchActivityResponse({
  /// List of cases that correspond to expected values of the 'on' property. This is an optional property and if not provided, the activity will execute activities provided in defaultActivities.
  final pulumi.Input<List<SwitchCaseResponse>?>? cases,

  /// List of activities to execute if no case condition is satisfied. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? defaultActivities,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// An expression that would evaluate to a string or integer. This is used to determine the block of activities in cases that will be executed.
  required final pulumi.Input<ExpressionResponse> on,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'Switch'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [defaultActivities].
  pulumi.Output<List<SwitchActivityResponseDefaultActivitiesUnion>?>?
  get defaultActivitiesValue => defaultActivities
      ?.toOutput()
      .apply<List<SwitchActivityResponseDefaultActivitiesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<SwitchActivityResponseDefaultActivitiesUnion>>(
              value,
              (items) => pulumi
                  .decodeList<SwitchActivityResponseDefaultActivitiesUnion>(
                    items,
                    SwitchActivityResponseDefaultActivitiesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cases':
          ?pulumi.Input.mapOptionalInputValue<
            List<SwitchCaseResponse>,
            List<Map<String, dynamic>>
          >(
            cases,
            (value) =>
                pulumi.Input.encodeList<
                  SwitchCaseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultActivities': ?defaultActivities,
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
      'name': name,
      'on':
          pulumi.Input.mapInputValue<ExpressionResponse, Map<String, dynamic>>(
            on,
            (value) => value.toMap(),
          ),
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
      cases: pulumi.decodeOptionalInput(
        map['cases'],
        (value) => pulumi.decodeObjectList(value, SwitchCaseResponse.fromMap),
      ),
      defaultActivities: pulumi.decodeOptionalInput(
        map['defaultActivities'],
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      on: pulumi.decodeObjectInput(map['on'], ExpressionResponse.fromMap),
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
sealed class SwitchActivityResponseDefaultActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SwitchActivityResponseDefaultActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAppendVariableActivityResponse(
        item,
      ),
    AzureDataExplorerCommandActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureFunctionActivityResponse(
        item,
      ),
    AzureMLBatchExecutionActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsControlActivityResponse(
        item,
      ),
    CopyActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsCopyActivityResponse(item),
    CustomActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsCustomActivityResponse(
        item,
      ),
    DataLakeAnalyticsUSQLActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksJobActivityResponse(
        item,
      ),
    DatabricksNotebookActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsDeleteActivityResponse(
        item,
      ),
    ExecuteDataFlowActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteDataFlowActivityResponse(
        item,
      ),
    ExecutePipelineActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecutePipelineActivityResponse(
        item,
      ),
    ExecuteSSISPackageActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecutionActivityResponse(
        item,
      ),
    FailActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsFailActivityResponse(item),
    FilterActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsFilterActivityResponse(
        item,
      ),
    ForEachActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsForEachActivityResponse(
        item,
      ),
    GetMetadataActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsGetMetadataActivityResponse(
        item,
      ),
    HDInsightHiveActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightHiveActivityResponse(
        item,
      ),
    HDInsightMapReduceActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightPigActivityResponse(
        item,
      ),
    HDInsightSparkActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightSparkActivityResponse(
        item,
      ),
    HDInsightStreamingActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsIfConditionActivityResponse(
        item,
      ),
    LookupActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsLookupActivityResponse(
        item,
      ),
    ScriptActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsScriptActivityResponse(
        item,
      ),
    SetVariableActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsSetVariableActivityResponse(
        item,
      ),
    SynapseSparkJobDefinitionActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsSwitchActivityResponse(
        item,
      ),
    SynapseNotebookActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsSynapseNotebookActivityResponse(
        item,
      ),
    UntilActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsUntilActivityResponse(item),
    ValidationActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsValidationActivityResponse(
        item,
      ),
    WaitActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsWaitActivityResponse(item),
    WebActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsWebActivityResponse(item),
    WebHookActivityResponse item =>
      SwitchActivityResponseDefaultActivitiesUnionAsWebHookActivityResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SwitchActivityResponseDefaultActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SwitchActivityResponseDefaultActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      SwitchActivityResponseDefaultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' =>
      SwitchActivityResponseDefaultActivitiesUnionAsControlActivityResponse(
        ControlActivityResponse.fromMap(map),
      ),
    'Copy' =>
      SwitchActivityResponseDefaultActivitiesUnionAsCopyActivityResponse(
        CopyActivityResponse.fromMap(map),
      ),
    'Custom' =>
      SwitchActivityResponseDefaultActivitiesUnionAsCustomActivityResponse(
        CustomActivityResponse.fromMap(map),
      ),
    'DataLakeAnalyticsU-SQL' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' =>
      SwitchActivityResponseDefaultActivitiesUnionAsDeleteActivityResponse(
        DeleteActivityResponse.fromMap(map),
      ),
    'ExecuteDataFlow' =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' =>
      SwitchActivityResponseDefaultActivitiesUnionAsExecutionActivityResponse(
        ExecutionActivityResponse.fromMap(map),
      ),
    'Fail' =>
      SwitchActivityResponseDefaultActivitiesUnionAsFailActivityResponse(
        FailActivityResponse.fromMap(map),
      ),
    'Filter' =>
      SwitchActivityResponseDefaultActivitiesUnionAsFilterActivityResponse(
        FilterActivityResponse.fromMap(map),
      ),
    'ForEach' =>
      SwitchActivityResponseDefaultActivitiesUnionAsForEachActivityResponse(
        ForEachActivityResponse.fromMap(map),
      ),
    'GetMetadata' =>
      SwitchActivityResponseDefaultActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      SwitchActivityResponseDefaultActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      SwitchActivityResponseDefaultActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' =>
      SwitchActivityResponseDefaultActivitiesUnionAsLookupActivityResponse(
        LookupActivityResponse.fromMap(map),
      ),
    'Script' =>
      SwitchActivityResponseDefaultActivitiesUnionAsScriptActivityResponse(
        ScriptActivityResponse.fromMap(map),
      ),
    'SetVariable' =>
      SwitchActivityResponseDefaultActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      SwitchActivityResponseDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      SwitchActivityResponseDefaultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' =>
      SwitchActivityResponseDefaultActivitiesUnionAsSwitchActivityResponse(
        SwitchActivityResponse.fromMap(map),
      ),
    'SynapseNotebook' =>
      SwitchActivityResponseDefaultActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' =>
      SwitchActivityResponseDefaultActivitiesUnionAsUntilActivityResponse(
        UntilActivityResponse.fromMap(map),
      ),
    'Validation' =>
      SwitchActivityResponseDefaultActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' =>
      SwitchActivityResponseDefaultActivitiesUnionAsWaitActivityResponse(
        WaitActivityResponse.fromMap(map),
      ),
    'WebActivity' =>
      SwitchActivityResponseDefaultActivitiesUnionAsWebActivityResponse(
        WebActivityResponse.fromMap(map),
      ),
    'WebHook' =>
      SwitchActivityResponseDefaultActivitiesUnionAsWebHookActivityResponse(
        WebHookActivityResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SwitchActivityResponseDefaultActivitiesUnion discriminator',
    ),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const SwitchActivityResponseDefaultActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends SwitchActivityResponseDefaultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
