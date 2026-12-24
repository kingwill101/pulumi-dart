import 'package:pulumi/pulumi.dart' as pulumi;

/// Pagination behavior of the listManagedInstances API method for this managed instance group.
enum InstanceGroupManagerListManagedInstancesResultsComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  pageless("PAGELESS"),
  paginated("PAGINATED");

  static InstanceGroupManagerListManagedInstancesResultsComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "PAGELESS" => .pageless,
    "PAGINATED" => .paginated,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerListManagedInstancesResultsComputeBeta value: $value',
    ),
  };
}
