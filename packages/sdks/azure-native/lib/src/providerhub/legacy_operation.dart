import 'package:pulumi/pulumi.dart' as pulumi;

enum LegacyOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  create("Create"),
  delete("Delete"),
  waiting("Waiting"),
  azureAsyncOperationWaiting("AzureAsyncOperationWaiting"),
  resourceCacheWaiting("ResourceCacheWaiting"),
  action("Action"),
  read("Read"),
  evaluateDeploymentOutput("EvaluateDeploymentOutput"),
  deploymentCleanup("DeploymentCleanup");

  static LegacyOperation fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Create" => .create,
    "Delete" => .delete,
    "Waiting" => .waiting,
    "AzureAsyncOperationWaiting" => .azureAsyncOperationWaiting,
    "ResourceCacheWaiting" => .resourceCacheWaiting,
    "Action" => .action,
    "Read" => .read,
    "EvaluateDeploymentOutput" => .evaluateDeploymentOutput,
    "DeploymentCleanup" => .deploymentCleanup,
    _ => throw ArgumentError('Unknown LegacyOperation value: $value'),
  };
}
