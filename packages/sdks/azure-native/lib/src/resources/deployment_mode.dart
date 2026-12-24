import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode that is used to deploy resources. This value can be either Incremental or Complete. In Incremental mode, resources are deployed without deleting existing resources that are not included in the template. In Complete mode, resources are deployed and existing resources in the resource group that are not included in the template are deleted. Be careful when using Complete mode as you may unintentionally delete resources.
enum DeploymentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIncremental("Incremental"),
  valueComplete("Complete");

  static DeploymentMode fromValue(String value) => switch (value) {
    "Incremental" => .valueIncremental,
    "Complete" => .valueComplete,
    _ => throw ArgumentError('Unknown DeploymentMode value: $value'),
  };
}
