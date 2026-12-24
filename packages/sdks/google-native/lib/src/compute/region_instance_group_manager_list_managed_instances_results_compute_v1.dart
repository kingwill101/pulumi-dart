import 'package:pulumi/pulumi.dart' as pulumi;

/// Pagination behavior of the listManagedInstances API method for this managed instance group.
enum RegionInstanceGroupManagerListManagedInstancesResultsComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  pageless("PAGELESS"),
  paginated("PAGINATED");

  static RegionInstanceGroupManagerListManagedInstancesResultsComputeV1
  fromValue(String value) => switch (value) {
    "PAGELESS" => .pageless,
    "PAGINATED" => .paginated,
    _ => throw ArgumentError(
      'Unknown RegionInstanceGroupManagerListManagedInstancesResultsComputeV1 value: $value',
    ),
  };
}
