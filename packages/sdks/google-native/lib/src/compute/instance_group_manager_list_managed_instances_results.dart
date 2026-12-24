import 'package:pulumi/pulumi.dart' as pulumi;

/// Pagination behavior of the listManagedInstances API method for this managed instance group.
enum InstanceGroupManagerListManagedInstancesResults(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  pageless("PAGELESS"),
  paginated("PAGINATED");

  static InstanceGroupManagerListManagedInstancesResults fromValue(
    String value,
  ) => switch (value) {
    "PAGELESS" => .pageless,
    "PAGINATED" => .paginated,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerListManagedInstancesResults value: $value',
    ),
  };
}
