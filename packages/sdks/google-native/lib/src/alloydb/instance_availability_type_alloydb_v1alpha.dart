import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability type of an Instance. If empty, defaults to REGIONAL for primary instances. For read pools, availability_type is always UNSPECIFIED. Instances in the read pools are evenly distributed across available zones within the region (i.e. read pools with more than one node will have a node in at least two zones).
enum InstanceAvailabilityTypeAlloydbV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  availabilityTypeUnspecified("AVAILABILITY_TYPE_UNSPECIFIED"),
  zonal("ZONAL"),
  regional("REGIONAL");

  static InstanceAvailabilityTypeAlloydbV1alpha fromValue(String value) =>
      switch (value) {
        "AVAILABILITY_TYPE_UNSPECIFIED" => .availabilityTypeUnspecified,
        "ZONAL" => .zonal,
        "REGIONAL" => .regional,
        _ => throw ArgumentError(
          'Unknown InstanceAvailabilityTypeAlloydbV1alpha value: $value',
        ),
      };
}
