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
import 'parameter_specification_response.dart';
import 'pipeline_folder_response.dart';
import 'pipeline_policy_response.dart';
import 'script_activity_response.dart';
import 'set_variable_activity_response.dart';
import 'sql_server_stored_procedure_activity_response.dart';
import 'switch_activity_response.dart';
import 'synapse_notebook_activity_response.dart';
import 'synapse_spark_job_definition_activity_response.dart';
import 'system_data_response.dart';
import 'until_activity_response.dart';
import 'validation_activity_response.dart';
import 'variable_specification_response.dart';
import 'wait_activity_response.dart';
import 'web_activity_response.dart';
import 'web_hook_activity_response.dart';

/// Result data returned by getPipeline.
class const GetPipelineResult({
  /// List of activities in pipeline.
  final List<dynamic>? activities,

  /// List of tags that can be used for describing the Pipeline.
  final List<dynamic>? annotations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The max number of concurrent runs for the pipeline.
  final int? concurrency,

  /// The description of the pipeline.
  final String? description,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// The folder that this Pipeline is in. If not specified, Pipeline will appear at the root level.
  final PipelineFolderResponse? folder,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// List of parameters for pipeline.
  final Map<String, ParameterSpecificationResponse>? parameters,

  /// Pipeline Policy.
  final PipelinePolicyResponse? policy,

  /// Dimensions emitted by Pipeline.
  final dynamic runDimensions,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// List of variables for pipeline.
  final Map<String, VariableSpecificationResponse>? variables,
}) {
  /// Typed view of [activities].
  List<GetPipelineResultActivitiesUnion>? get activitiesValue =>
      pulumi.decodeOptional<List<GetPipelineResultActivitiesUnion>>(
        activities,
        (items) => pulumi.decodeList<GetPipelineResultActivitiesUnion>(
          items,
          GetPipelineResultActivitiesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': ?activities,
      'annotations': ?annotations,
      'azureApiVersion': ?azureApiVersion,
      'concurrency': ?concurrency,
      'description': ?description,
      'etag': ?etag,
      'folder': ?folder?.toMap(),
      'id': ?id,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterSpecificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policy': ?policy?.toMap(),
      'runDimensions': ?runDimensions,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'variables': ?switch (variables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            VariableSpecificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptional(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      concurrency: pulumi.decodeOptional(map['concurrency'], pulumi.decodeInt),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeNullableObject(
        map['folder'],
        PipelineFolderResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      policy: pulumi.decodeNullableObject(
        map['policy'],
        PipelinePolicyResponse.fromMap,
      ),
      runDimensions: pulumi.decodeOptional(
        map['runDimensions'],
        (value) => value,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      variables: pulumi.decodeOptional(
        map['variables'],
        (value) => pulumi.decodeObjectMap(
          value,
          VariableSpecificationResponse.fromMap,
        ),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetPipelineResultActivitiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetPipelineResultActivitiesUnion item => item,
    AppendVariableActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAppendVariableActivityResponse(item),
    AzureDataExplorerCommandActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        item,
      ),
    AzureFunctionActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAzureFunctionActivityResponse(item),
    AzureMLBatchExecutionActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        item,
      ),
    AzureMLExecutePipelineActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        item,
      ),
    AzureMLUpdateResourceActivityResponse item =>
      GetPipelineResultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        item,
      ),
    ControlActivityResponse item =>
      GetPipelineResultActivitiesUnionAsControlActivityResponse(item),
    CopyActivityResponse item =>
      GetPipelineResultActivitiesUnionAsCopyActivityResponse(item),
    CustomActivityResponse item =>
      GetPipelineResultActivitiesUnionAsCustomActivityResponse(item),
    DataLakeAnalyticsUSQLActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        item,
      ),
    DatabricksJobActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDatabricksJobActivityResponse(item),
    DatabricksNotebookActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDatabricksNotebookActivityResponse(
        item,
      ),
    DatabricksSparkJarActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDatabricksSparkJarActivityResponse(
        item,
      ),
    DatabricksSparkPythonActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        item,
      ),
    DeleteActivityResponse item =>
      GetPipelineResultActivitiesUnionAsDeleteActivityResponse(item),
    ExecuteDataFlowActivityResponse item =>
      GetPipelineResultActivitiesUnionAsExecuteDataFlowActivityResponse(item),
    ExecutePipelineActivityResponse item =>
      GetPipelineResultActivitiesUnionAsExecutePipelineActivityResponse(item),
    ExecuteSSISPackageActivityResponse item =>
      GetPipelineResultActivitiesUnionAsExecuteSSISPackageActivityResponse(
        item,
      ),
    ExecuteWranglingDataflowActivityResponse item =>
      GetPipelineResultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        item,
      ),
    ExecutionActivityResponse item =>
      GetPipelineResultActivitiesUnionAsExecutionActivityResponse(item),
    FailActivityResponse item =>
      GetPipelineResultActivitiesUnionAsFailActivityResponse(item),
    FilterActivityResponse item =>
      GetPipelineResultActivitiesUnionAsFilterActivityResponse(item),
    ForEachActivityResponse item =>
      GetPipelineResultActivitiesUnionAsForEachActivityResponse(item),
    GetMetadataActivityResponse item =>
      GetPipelineResultActivitiesUnionAsGetMetadataActivityResponse(item),
    HDInsightHiveActivityResponse item =>
      GetPipelineResultActivitiesUnionAsHDInsightHiveActivityResponse(item),
    HDInsightMapReduceActivityResponse item =>
      GetPipelineResultActivitiesUnionAsHDInsightMapReduceActivityResponse(
        item,
      ),
    HDInsightPigActivityResponse item =>
      GetPipelineResultActivitiesUnionAsHDInsightPigActivityResponse(item),
    HDInsightSparkActivityResponse item =>
      GetPipelineResultActivitiesUnionAsHDInsightSparkActivityResponse(item),
    HDInsightStreamingActivityResponse item =>
      GetPipelineResultActivitiesUnionAsHDInsightStreamingActivityResponse(
        item,
      ),
    IfConditionActivityResponse item =>
      GetPipelineResultActivitiesUnionAsIfConditionActivityResponse(item),
    LookupActivityResponse item =>
      GetPipelineResultActivitiesUnionAsLookupActivityResponse(item),
    ScriptActivityResponse item =>
      GetPipelineResultActivitiesUnionAsScriptActivityResponse(item),
    SetVariableActivityResponse item =>
      GetPipelineResultActivitiesUnionAsSetVariableActivityResponse(item),
    SynapseSparkJobDefinitionActivityResponse item =>
      GetPipelineResultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        item,
      ),
    SqlServerStoredProcedureActivityResponse item =>
      GetPipelineResultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        item,
      ),
    SwitchActivityResponse item =>
      GetPipelineResultActivitiesUnionAsSwitchActivityResponse(item),
    SynapseNotebookActivityResponse item =>
      GetPipelineResultActivitiesUnionAsSynapseNotebookActivityResponse(item),
    UntilActivityResponse item =>
      GetPipelineResultActivitiesUnionAsUntilActivityResponse(item),
    ValidationActivityResponse item =>
      GetPipelineResultActivitiesUnionAsValidationActivityResponse(item),
    WaitActivityResponse item =>
      GetPipelineResultActivitiesUnionAsWaitActivityResponse(item),
    WebActivityResponse item =>
      GetPipelineResultActivitiesUnionAsWebActivityResponse(item),
    WebHookActivityResponse item =>
      GetPipelineResultActivitiesUnionAsWebHookActivityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetPipelineResultActivitiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetPipelineResultActivitiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AppendVariable' =>
      GetPipelineResultActivitiesUnionAsAppendVariableActivityResponse(
        AppendVariableActivityResponse.fromMap(map),
      ),
    'AzureDataExplorerCommand' =>
      GetPipelineResultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
        AzureDataExplorerCommandActivityResponse.fromMap(map),
      ),
    'AzureFunctionActivity' =>
      GetPipelineResultActivitiesUnionAsAzureFunctionActivityResponse(
        AzureFunctionActivityResponse.fromMap(map),
      ),
    'AzureMLBatchExecution' =>
      GetPipelineResultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
        AzureMLBatchExecutionActivityResponse.fromMap(map),
      ),
    'AzureMLExecutePipeline' =>
      GetPipelineResultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
        AzureMLExecutePipelineActivityResponse.fromMap(map),
      ),
    'AzureMLUpdateResource' =>
      GetPipelineResultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
        AzureMLUpdateResourceActivityResponse.fromMap(map),
      ),
    'Container' => GetPipelineResultActivitiesUnionAsControlActivityResponse(
      ControlActivityResponse.fromMap(map),
    ),
    'Copy' => GetPipelineResultActivitiesUnionAsCopyActivityResponse(
      CopyActivityResponse.fromMap(map),
    ),
    'Custom' => GetPipelineResultActivitiesUnionAsCustomActivityResponse(
      CustomActivityResponse.fromMap(map),
    ),
    'DataLakeAnalyticsU-SQL' =>
      GetPipelineResultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
        DataLakeAnalyticsUSQLActivityResponse.fromMap(map),
      ),
    'DatabricksJob' =>
      GetPipelineResultActivitiesUnionAsDatabricksJobActivityResponse(
        DatabricksJobActivityResponse.fromMap(map),
      ),
    'DatabricksNotebook' =>
      GetPipelineResultActivitiesUnionAsDatabricksNotebookActivityResponse(
        DatabricksNotebookActivityResponse.fromMap(map),
      ),
    'DatabricksSparkJar' =>
      GetPipelineResultActivitiesUnionAsDatabricksSparkJarActivityResponse(
        DatabricksSparkJarActivityResponse.fromMap(map),
      ),
    'DatabricksSparkPython' =>
      GetPipelineResultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
        DatabricksSparkPythonActivityResponse.fromMap(map),
      ),
    'Delete' => GetPipelineResultActivitiesUnionAsDeleteActivityResponse(
      DeleteActivityResponse.fromMap(map),
    ),
    'ExecuteDataFlow' =>
      GetPipelineResultActivitiesUnionAsExecuteDataFlowActivityResponse(
        ExecuteDataFlowActivityResponse.fromMap(map),
      ),
    'ExecutePipeline' =>
      GetPipelineResultActivitiesUnionAsExecutePipelineActivityResponse(
        ExecutePipelineActivityResponse.fromMap(map),
      ),
    'ExecuteSSISPackage' =>
      GetPipelineResultActivitiesUnionAsExecuteSSISPackageActivityResponse(
        ExecuteSSISPackageActivityResponse.fromMap(map),
      ),
    'ExecuteWranglingDataflow' =>
      GetPipelineResultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
        ExecuteWranglingDataflowActivityResponse.fromMap(map),
      ),
    'Execution' => GetPipelineResultActivitiesUnionAsExecutionActivityResponse(
      ExecutionActivityResponse.fromMap(map),
    ),
    'Fail' => GetPipelineResultActivitiesUnionAsFailActivityResponse(
      FailActivityResponse.fromMap(map),
    ),
    'Filter' => GetPipelineResultActivitiesUnionAsFilterActivityResponse(
      FilterActivityResponse.fromMap(map),
    ),
    'ForEach' => GetPipelineResultActivitiesUnionAsForEachActivityResponse(
      ForEachActivityResponse.fromMap(map),
    ),
    'GetMetadata' =>
      GetPipelineResultActivitiesUnionAsGetMetadataActivityResponse(
        GetMetadataActivityResponse.fromMap(map),
      ),
    'HDInsightHive' =>
      GetPipelineResultActivitiesUnionAsHDInsightHiveActivityResponse(
        HDInsightHiveActivityResponse.fromMap(map),
      ),
    'HDInsightMapReduce' =>
      GetPipelineResultActivitiesUnionAsHDInsightMapReduceActivityResponse(
        HDInsightMapReduceActivityResponse.fromMap(map),
      ),
    'HDInsightPig' =>
      GetPipelineResultActivitiesUnionAsHDInsightPigActivityResponse(
        HDInsightPigActivityResponse.fromMap(map),
      ),
    'HDInsightSpark' =>
      GetPipelineResultActivitiesUnionAsHDInsightSparkActivityResponse(
        HDInsightSparkActivityResponse.fromMap(map),
      ),
    'HDInsightStreaming' =>
      GetPipelineResultActivitiesUnionAsHDInsightStreamingActivityResponse(
        HDInsightStreamingActivityResponse.fromMap(map),
      ),
    'IfCondition' =>
      GetPipelineResultActivitiesUnionAsIfConditionActivityResponse(
        IfConditionActivityResponse.fromMap(map),
      ),
    'Lookup' => GetPipelineResultActivitiesUnionAsLookupActivityResponse(
      LookupActivityResponse.fromMap(map),
    ),
    'Script' => GetPipelineResultActivitiesUnionAsScriptActivityResponse(
      ScriptActivityResponse.fromMap(map),
    ),
    'SetVariable' =>
      GetPipelineResultActivitiesUnionAsSetVariableActivityResponse(
        SetVariableActivityResponse.fromMap(map),
      ),
    'SparkJob' =>
      GetPipelineResultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
        SynapseSparkJobDefinitionActivityResponse.fromMap(map),
      ),
    'SqlServerStoredProcedure' =>
      GetPipelineResultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
        SqlServerStoredProcedureActivityResponse.fromMap(map),
      ),
    'Switch' => GetPipelineResultActivitiesUnionAsSwitchActivityResponse(
      SwitchActivityResponse.fromMap(map),
    ),
    'SynapseNotebook' =>
      GetPipelineResultActivitiesUnionAsSynapseNotebookActivityResponse(
        SynapseNotebookActivityResponse.fromMap(map),
      ),
    'Until' => GetPipelineResultActivitiesUnionAsUntilActivityResponse(
      UntilActivityResponse.fromMap(map),
    ),
    'Validation' =>
      GetPipelineResultActivitiesUnionAsValidationActivityResponse(
        ValidationActivityResponse.fromMap(map),
      ),
    'Wait' => GetPipelineResultActivitiesUnionAsWaitActivityResponse(
      WaitActivityResponse.fromMap(map),
    ),
    'WebActivity' => GetPipelineResultActivitiesUnionAsWebActivityResponse(
      WebActivityResponse.fromMap(map),
    ),
    'WebHook' => GetPipelineResultActivitiesUnionAsWebHookActivityResponse(
      WebHookActivityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetPipelineResultActivitiesUnion discriminator',
    ),
  };
}

final class const GetPipelineResultActivitiesUnionAsAppendVariableActivityResponse(
  final AppendVariableActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppendVariable', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsAzureDataExplorerCommandActivityResponse(
  final AzureDataExplorerCommandActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerCommand',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsAzureFunctionActivityResponse(
  final AzureFunctionActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFunctionActivity',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsAzureMLBatchExecutionActivityResponse(
  final AzureMLBatchExecutionActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLBatchExecution',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsAzureMLExecutePipelineActivityResponse(
  final AzureMLExecutePipelineActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLExecutePipeline',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsAzureMLUpdateResourceActivityResponse(
  final AzureMLUpdateResourceActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMLUpdateResource',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsControlActivityResponse(
  final ControlActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsCopyActivityResponse(
  final CopyActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Copy', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsCustomActivityResponse(
  final CustomActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Custom', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsDataLakeAnalyticsUSQLActivityResponse(
  final DataLakeAnalyticsUSQLActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DataLakeAnalyticsU-SQL',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsDatabricksJobActivityResponse(
  final DatabricksJobActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DatabricksJob', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsDatabricksNotebookActivityResponse(
  final DatabricksNotebookActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksNotebook',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsDatabricksSparkJarActivityResponse(
  final DatabricksSparkJarActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkJar',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsDatabricksSparkPythonActivityResponse(
  final DatabricksSparkPythonActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DatabricksSparkPython',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsDeleteActivityResponse(
  final DeleteActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Delete', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsExecuteDataFlowActivityResponse(
  final ExecuteDataFlowActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecuteDataFlow', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsExecutePipelineActivityResponse(
  final ExecutePipelineActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecutePipeline', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsExecuteSSISPackageActivityResponse(
  final ExecuteSSISPackageActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteSSISPackage',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsExecuteWranglingDataflowActivityResponse(
  final ExecuteWranglingDataflowActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ExecuteWranglingDataflow',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsExecutionActivityResponse(
  final ExecutionActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Execution', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsFailActivityResponse(
  final FailActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Fail', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsFilterActivityResponse(
  final FilterActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Filter', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsForEachActivityResponse(
  final ForEachActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ForEach', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsGetMetadataActivityResponse(
  final GetMetadataActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GetMetadata', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsHDInsightHiveActivityResponse(
  final HDInsightHiveActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightHive', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsHDInsightMapReduceActivityResponse(
  final HDInsightMapReduceActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightMapReduce',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsHDInsightPigActivityResponse(
  final HDInsightPigActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightPig', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsHDInsightSparkActivityResponse(
  final HDInsightSparkActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsightSpark', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsHDInsightStreamingActivityResponse(
  final HDInsightStreamingActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightStreaming',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsIfConditionActivityResponse(
  final IfConditionActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IfCondition', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsLookupActivityResponse(
  final LookupActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lookup', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsScriptActivityResponse(
  final ScriptActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Script', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsSetVariableActivityResponse(
  final SetVariableActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SetVariable', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsSynapseSparkJobDefinitionActivityResponse(
  final SynapseSparkJobDefinitionActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkJob', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsSqlServerStoredProcedureActivityResponse(
  final SqlServerStoredProcedureActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlServerStoredProcedure',
    ...value.toMap(),
  };
}

final class const GetPipelineResultActivitiesUnionAsSwitchActivityResponse(
  final SwitchActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Switch', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsSynapseNotebookActivityResponse(
  final SynapseNotebookActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SynapseNotebook', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsUntilActivityResponse(
  final UntilActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Until', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsValidationActivityResponse(
  final ValidationActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Validation', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsWaitActivityResponse(
  final WaitActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Wait', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsWebActivityResponse(
  final WebActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebActivity', ...value.toMap()};
}

final class const GetPipelineResultActivitiesUnionAsWebHookActivityResponse(
  final WebHookActivityResponse value,
) extends GetPipelineResultActivitiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebHook', ...value.toMap()};
}
