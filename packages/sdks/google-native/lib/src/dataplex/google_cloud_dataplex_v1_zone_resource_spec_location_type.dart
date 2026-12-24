import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The location type of the resources that are allowed to be attached to the assets within this zone.
enum GoogleCloudDataplexV1ZoneResourceSpecLocationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  locationTypeUnspecified("LOCATION_TYPE_UNSPECIFIED"),
  singleRegion("SINGLE_REGION"),
  multiRegion("MULTI_REGION");

  static GoogleCloudDataplexV1ZoneResourceSpecLocationType fromValue(
    String value,
  ) => switch (value) {
    "LOCATION_TYPE_UNSPECIFIED" => .locationTypeUnspecified,
    "SINGLE_REGION" => .singleRegion,
    "MULTI_REGION" => .multiRegion,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDataplexV1ZoneResourceSpecLocationType value: $value',
    ),
  };
}
