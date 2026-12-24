import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets a value indicating whether data plane (clusters) to control plane communication happen over private endpoint. Supported values are 'AllRules' and 'NoAzureDatabricksRules'. 'NoAzureServiceRules' value is for internal use only. Not allowed in Serverless ComputeMode workspace.
enum RequiredNsgRules(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allRules("AllRules"),
  noAzureDatabricksRules("NoAzureDatabricksRules"),
  noAzureServiceRules("NoAzureServiceRules");

  static RequiredNsgRules fromValue(String value) => switch (value) {
    "AllRules" => .allRules,
    "NoAzureDatabricksRules" => .noAzureDatabricksRules,
    "NoAzureServiceRules" => .noAzureServiceRules,
    _ => throw ArgumentError('Unknown RequiredNsgRules value: $value'),
  };
}
