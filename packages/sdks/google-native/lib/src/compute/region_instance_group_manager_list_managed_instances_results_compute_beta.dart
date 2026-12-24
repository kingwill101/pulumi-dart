import 'package:pulumi/pulumi.dart' as pulumi;

/// Pagination behavior of the listManagedInstances API method for this managed instance group.
enum RegionInstanceGroupManagerListManagedInstancesResultsComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  pageless("PAGELESS"),
  paginated("PAGINATED");

  static RegionInstanceGroupManagerListManagedInstancesResultsComputeBeta
  fromValue(String value) => switch (value) {
    "PAGELESS" => .pageless,
    "PAGINATED" => .paginated,
    _ => throw ArgumentError(
      'Unknown RegionInstanceGroupManagerListManagedInstancesResultsComputeBeta value: $value',
    ),
  };
}
