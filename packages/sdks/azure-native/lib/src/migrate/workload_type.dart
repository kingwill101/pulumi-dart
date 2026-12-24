import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the instance type.
enum WorkloadType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIISWorkload("IISWorkload"),
  valueApacheTomcatWorkload("ApacheTomcatWorkload");

  static WorkloadType fromValue(String value) => switch (value) {
    "IISWorkload" => .valueIISWorkload,
    "ApacheTomcatWorkload" => .valueApacheTomcatWorkload,
    _ => throw ArgumentError('Unknown WorkloadType value: $value'),
  };
}
