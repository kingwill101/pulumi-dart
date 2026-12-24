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

/// This activity evaluates a boolean expression and executes either the activities under the ifTrueActivities property or the ifFalseActivities property depending on the result of the expression.
class const IfConditionActivityResponse({
  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// An expression that would evaluate to Boolean. This is used to determine the block of activities (ifTrueActivities or ifFalseActivities) that will be executed.
  required final pulumi.Input<ExpressionResponse> expression,

  /// List of activities to execute if expression is evaluated to false. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? ifFalseActivities,

  /// List of activities to execute if expression is evaluated to true. This is an optional property and if not provided, the activity will exit without any action.
  final pulumi.Input<List<dynamic>?>? ifTrueActivities,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'IfCondition'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [ifFalseActivities].
  pulumi.Output<List<IfConditionActivityResponseIfFalseActivitiesUnion>?>?
  get ifFalseActivitiesValue => ifFalseActivities
      ?.toOutput()
      .apply<List<IfConditionActivityResponseIfFalseActivitiesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<IfConditionActivityResponseIfFalseActivitiesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    IfConditionActivityResponseIfFalseActivitiesUnion
                  >(
                    items,
                    IfConditionActivityResponseIfFalseActivitiesUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [ifTrueActivities].
  pulumi.Output<List<IfConditionActivityResponseIfTrueActivitiesUnion>?>?
  get ifTrueActivitiesValue => ifTrueActivities
      ?.toOutput()
      .apply<List<IfConditionActivityResponseIfTrueActivitiesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<IfConditionActivityResponseIfTrueActivitiesUnion>
            >(
              value,
              (items) => pulumi
                  .decodeList<IfConditionActivityResponseIfTrueActivitiesUnion>(
                    items,
                    IfConditionActivityResponseIfTrueActivitiesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'ifFalseActivities': ?ifFalseActivities,
      'ifTrueActivities': ?ifTrueActivities,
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
sealed class IfConditionActivityResponseIfFalseActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IfConditionActivityResponseIfFalseActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAppendVariableActivityResponse(
        item,
      ),
    AzureDataExplorerCommandActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureFunctionActivityResponse(
        item,
      ),
    AzureMLBatchExecutionActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsControlActivityResponse(
        item,
      ),
    CopyActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsCopyActivityResponse(
        item,
      ),
    CustomActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsCustomActivityResponse(
        item,
      ),
    DataLakeAnalyticsUSQLActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksJobActivityResponse(
        item,
      ),
    DatabricksNotebookActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDeleteActivityResponse(
        item,
      ),
    ExecuteDataFlowActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteDataFlowActivityResponse(
        item,
      ),
    ExecutePipelineActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecutePipelineActivityResponse(
        item,
      ),
    ExecuteSSISPackageActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecutionActivityResponse(
        item,
      ),
    FailActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsFailActivityResponse(
        item,
      ),
    FilterActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsFilterActivityResponse(
        item,
      ),
    ForEachActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsForEachActivityResponse(
        item,
      ),
    GetMetadataActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsGetMetadataActivityResponse(
        item,
      ),
    HDInsightHiveActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightHiveActivityResponse(
        item,
      ),
    HDInsightMapReduceActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightPigActivityResponse(
        item,
      ),
    HDInsightSparkActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightSparkActivityResponse(
        item,
      ),
    HDInsightStreamingActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsIfConditionActivityResponse(
        item,
      ),
    LookupActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsLookupActivityResponse(
        item,
      ),
    ScriptActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsScriptActivityResponse(
        item,
      ),
    SetVariableActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSetVariableActivityResponse(
        item,
      ),
    SynapseSparkJobDefinitionActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSwitchActivityResponse(
        item,
      ),
    SynapseNotebookActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseNotebookActivityResponse(
        item,
      ),
    UntilActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsUntilActivityResponse(
        item,
      ),
    ValidationActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsValidationActivityResponse(
        item,
      ),
    WaitActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWaitActivityResponse(
        item,
      ),
    WebActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWebActivityResponse(
        item,
      ),
    WebHookActivityResponse item =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWebHookActivityResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      IfConditionActivityResponseIfFalseActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IfConditionActivityResponseIfFalseActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsControlActivityResponse(
        ControlActivityResponse.fromMap(map),
      ),
    'Copy' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsCopyActivityResponse(
        CopyActivityResponse.fromMap(map),
      ),
    'Custom' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsCustomActivityResponse(
        CustomActivityResponse.fromMap(map),
      ),
    'DataLakeAnalyticsU-SQL' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsDeleteActivityResponse(
        DeleteActivityResponse.fromMap(map),
      ),
    'ExecuteDataFlow' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsExecutionActivityResponse(
        ExecutionActivityResponse.fromMap(map),
      ),
    'Fail' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsFailActivityResponse(
        FailActivityResponse.fromMap(map),
      ),
    'Filter' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsFilterActivityResponse(
        FilterActivityResponse.fromMap(map),
      ),
    'ForEach' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsForEachActivityResponse(
        ForEachActivityResponse.fromMap(map),
      ),
    'GetMetadata' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsLookupActivityResponse(
        LookupActivityResponse.fromMap(map),
      ),
    'Script' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsScriptActivityResponse(
        ScriptActivityResponse.fromMap(map),
      ),
    'SetVariable' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSwitchActivityResponse(
        SwitchActivityResponse.fromMap(map),
      ),
    'SynapseNotebook' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsUntilActivityResponse(
        UntilActivityResponse.fromMap(map),
      ),
    'Validation' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWaitActivityResponse(
        WaitActivityResponse.fromMap(map),
      ),
    'WebActivity' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWebActivityResponse(
        WebActivityResponse.fromMap(map),
      ),
    'WebHook' =>
      IfConditionActivityResponseIfFalseActivitiesUnionAsWebHookActivityResponse(
        WebHookActivityResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IfConditionActivityResponseIfFalseActivitiesUnion discriminator',
    ),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const IfConditionActivityResponseIfFalseActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends IfConditionActivityResponseIfFalseActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class IfConditionActivityResponseIfTrueActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IfConditionActivityResponseIfTrueActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAppendVariableActivityResponse(
        item,
      ),
    AzureDataExplorerCommandActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureFunctionActivityResponse(
        item,
      ),
    AzureMLBatchExecutionActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsControlActivityResponse(
        item,
      ),
    CopyActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsCopyActivityResponse(
        item,
      ),
    CustomActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsCustomActivityResponse(
        item,
      ),
    DataLakeAnalyticsUSQLActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksJobActivityResponse(
        item,
      ),
    DatabricksNotebookActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDeleteActivityResponse(
        item,
      ),
    ExecuteDataFlowActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteDataFlowActivityResponse(
        item,
      ),
    ExecutePipelineActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecutePipelineActivityResponse(
        item,
      ),
    ExecuteSSISPackageActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecutionActivityResponse(
        item,
      ),
    FailActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsFailActivityResponse(
        item,
      ),
    FilterActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsFilterActivityResponse(
        item,
      ),
    ForEachActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsForEachActivityResponse(
        item,
      ),
    GetMetadataActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsGetMetadataActivityResponse(
        item,
      ),
    HDInsightHiveActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightHiveActivityResponse(
        item,
      ),
    HDInsightMapReduceActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightPigActivityResponse(
        item,
      ),
    HDInsightSparkActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightSparkActivityResponse(
        item,
      ),
    HDInsightStreamingActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsIfConditionActivityResponse(
        item,
      ),
    LookupActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsLookupActivityResponse(
        item,
      ),
    ScriptActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsScriptActivityResponse(
        item,
      ),
    SetVariableActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSetVariableActivityResponse(
        item,
      ),
    SynapseSparkJobDefinitionActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSwitchActivityResponse(
        item,
      ),
    SynapseNotebookActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseNotebookActivityResponse(
        item,
      ),
    UntilActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsUntilActivityResponse(
        item,
      ),
    ValidationActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsValidationActivityResponse(
        item,
      ),
    WaitActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWaitActivityResponse(
        item,
      ),
    WebActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWebActivityResponse(
        item,
      ),
    WebHookActivityResponse item =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWebHookActivityResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      IfConditionActivityResponseIfTrueActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IfConditionActivityResponseIfTrueActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsControlActivityResponse(
        ControlActivityResponse.fromMap(map),
      ),
    'Copy' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsCopyActivityResponse(
        CopyActivityResponse.fromMap(map),
      ),
    'Custom' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsCustomActivityResponse(
        CustomActivityResponse.fromMap(map),
      ),
    'DataLakeAnalyticsU-SQL' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsDeleteActivityResponse(
        DeleteActivityResponse.fromMap(map),
      ),
    'ExecuteDataFlow' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsExecutionActivityResponse(
        ExecutionActivityResponse.fromMap(map),
      ),
    'Fail' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsFailActivityResponse(
        FailActivityResponse.fromMap(map),
      ),
    'Filter' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsFilterActivityResponse(
        FilterActivityResponse.fromMap(map),
      ),
    'ForEach' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsForEachActivityResponse(
        ForEachActivityResponse.fromMap(map),
      ),
    'GetMetadata' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsLookupActivityResponse(
        LookupActivityResponse.fromMap(map),
      ),
    'Script' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsScriptActivityResponse(
        ScriptActivityResponse.fromMap(map),
      ),
    'SetVariable' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSwitchActivityResponse(
        SwitchActivityResponse.fromMap(map),
      ),
    'SynapseNotebook' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsUntilActivityResponse(
        UntilActivityResponse.fromMap(map),
      ),
    'Validation' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWaitActivityResponse(
        WaitActivityResponse.fromMap(map),
      ),
    'WebActivity' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWebActivityResponse(
        WebActivityResponse.fromMap(map),
      ),
    'WebHook' =>
      IfConditionActivityResponseIfTrueActivitiesUnionAsWebHookActivityResponse(
        WebHookActivityResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IfConditionActivityResponseIfTrueActivitiesUnion discriminator',
    ),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const IfConditionActivityResponseIfTrueActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends IfConditionActivityResponseIfTrueActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
