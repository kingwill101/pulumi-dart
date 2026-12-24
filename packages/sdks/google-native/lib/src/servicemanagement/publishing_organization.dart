import 'package:pulumi/pulumi.dart' as pulumi;

/// For whom the client library is being published.
enum PublishingOrganization(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clientLibraryOrganizationUnspecified(
    "CLIENT_LIBRARY_ORGANIZATION_UNSPECIFIED",
  ),
  cloud("CLOUD"),
  ads("ADS"),
  photos("PHOTOS"),
  streetView("STREET_VIEW"),
  shopping("SHOPPING"),
  geo("GEO"),
  generativeAi("GENERATIVE_AI");

  static PublishingOrganization fromValue(String value) => switch (value) {
    "CLIENT_LIBRARY_ORGANIZATION_UNSPECIFIED" =>
      .clientLibraryOrganizationUnspecified,
    "CLOUD" => .cloud,
    "ADS" => .ads,
    "PHOTOS" => .photos,
    "STREET_VIEW" => .streetView,
    "SHOPPING" => .shopping,
    "GEO" => .geo,
    "GENERATIVE_AI" => .generativeAi,
    _ => throw ArgumentError('Unknown PublishingOrganization value: $value'),
  };
}
