import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the deployment target platform.
enum WorkloadDeploymentTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureKubernetesService("AzureKubernetesService"),
  valueAzureAppServiceContainer("AzureAppServiceContainer"),
  valueAzureAppServiceNative("AzureAppServiceNative");

  static WorkloadDeploymentTarget fromValue(String value) => switch (value) {
    "AzureKubernetesService" => .valueAzureKubernetesService,
    "AzureAppServiceContainer" => .valueAzureAppServiceContainer,
    "AzureAppServiceNative" => .valueAzureAppServiceNative,
    _ => throw ArgumentError('Unknown WorkloadDeploymentTarget value: $value'),
  };
}
