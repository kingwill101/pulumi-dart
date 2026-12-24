import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The type of the deployment
enum BatchDeploymentConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  model("Model"),
  pipelineComponent("PipelineComponent");

  static BatchDeploymentConfigurationType fromValue(String value) =>
      switch (value) {
        "Model" => .model,
        "PipelineComponent" => .pipelineComponent,
        _ => throw ArgumentError(
          'Unknown BatchDeploymentConfigurationType value: $value',
        ),
      };
}
