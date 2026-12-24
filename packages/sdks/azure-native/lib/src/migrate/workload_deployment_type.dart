import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the instance type.
enum WorkloadDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIISAKSWorkloadDeployment("IISAKSWorkloadDeployment"),
  valueApacheTomcatAKSWorkloadDeployment("ApacheTomcatAKSWorkloadDeployment");

  static WorkloadDeploymentType fromValue(String value) => switch (value) {
    "IISAKSWorkloadDeployment" => .valueIISAKSWorkloadDeployment,
    "ApacheTomcatAKSWorkloadDeployment" =>
      .valueApacheTomcatAKSWorkloadDeployment,
    _ => throw ArgumentError('Unknown WorkloadDeploymentType value: $value'),
  };
}
