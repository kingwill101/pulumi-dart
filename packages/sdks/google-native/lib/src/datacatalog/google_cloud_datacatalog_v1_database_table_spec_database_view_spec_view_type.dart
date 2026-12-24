import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of this view.
enum GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  viewTypeUnspecified("VIEW_TYPE_UNSPECIFIED"),
  standardView("STANDARD_VIEW"),
  materializedView("MATERIALIZED_VIEW");

  static GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType
  fromValue(String value) => switch (value) {
    "VIEW_TYPE_UNSPECIFIED" => .viewTypeUnspecified,
    "STANDARD_VIEW" => .standardView,
    "MATERIALIZED_VIEW" => .materializedView,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType value: $value',
    ),
  };
}
