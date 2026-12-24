import 'package:pulumi/pulumi.dart' as pulumi;

/// ID of the config module.
enum EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedTaskModule("UNSPECIFIED_TASK_MODULE"),
  label("LABEL"),
  errorHandling("ERROR_HANDLING"),
  taskParamTable("TASK_PARAM_TABLE"),
  taskParamForm("TASK_PARAM_FORM"),
  precondition("PRECONDITION"),
  scriptEditor("SCRIPT_EDITOR"),
  rpc("RPC"),
  taskSummary("TASK_SUMMARY"),
  suspension("SUSPENSION"),
  rpcTyped("RPC_TYPED"),
  subWorkflow("SUB_WORKFLOW"),
  appsScriptNavigator("APPS_SCRIPT_NAVIGATOR"),
  subWorkflowForEachLoop("SUB_WORKFLOW_FOR_EACH_LOOP"),
  fieldMapping("FIELD_MAPPING"),
  readme("README"),
  restCaller("REST_CALLER"),
  subWorkflowScatterGather("SUB_WORKFLOW_SCATTER_GATHER"),
  cloudSql("CLOUD_SQL"),
  genericConnectorTask("GENERIC_CONNECTOR_TASK");

  static EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED_TASK_MODULE" => .unspecifiedTaskModule,
    "LABEL" => .label,
    "ERROR_HANDLING" => .errorHandling,
    "TASK_PARAM_TABLE" => .taskParamTable,
    "TASK_PARAM_FORM" => .taskParamForm,
    "PRECONDITION" => .precondition,
    "SCRIPT_EDITOR" => .scriptEditor,
    "RPC" => .rpc,
    "TASK_SUMMARY" => .taskSummary,
    "SUSPENSION" => .suspension,
    "RPC_TYPED" => .rpcTyped,
    "SUB_WORKFLOW" => .subWorkflow,
    "APPS_SCRIPT_NAVIGATOR" => .appsScriptNavigator,
    "SUB_WORKFLOW_FOR_EACH_LOOP" => .subWorkflowForEachLoop,
    "FIELD_MAPPING" => .fieldMapping,
    "README" => .readme,
    "REST_CALLER" => .restCaller,
    "SUB_WORKFLOW_SCATTER_GATHER" => .subWorkflowScatterGather,
    "CLOUD_SQL" => .cloudSql,
    "GENERIC_CONNECTOR_TASK" => .genericConnectorTask,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId value: $value',
    ),
  };
}
