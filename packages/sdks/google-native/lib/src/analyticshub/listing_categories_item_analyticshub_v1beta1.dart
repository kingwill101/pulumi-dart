import 'package:pulumi/pulumi.dart' as pulumi;

enum ListingCategoriesItemAnalyticshubV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  categoryUnspecified("CATEGORY_UNSPECIFIED"),
  categoryOthers("CATEGORY_OTHERS"),
  categoryAdvertisingAndMarketing("CATEGORY_ADVERTISING_AND_MARKETING"),
  categoryCommerce("CATEGORY_COMMERCE"),
  categoryClimateAndEnvironment("CATEGORY_CLIMATE_AND_ENVIRONMENT"),
  categoryDemographics("CATEGORY_DEMOGRAPHICS"),
  categoryEconomics("CATEGORY_ECONOMICS"),
  categoryEducation("CATEGORY_EDUCATION"),
  categoryEnergy("CATEGORY_ENERGY"),
  categoryFinancial("CATEGORY_FINANCIAL"),
  categoryGaming("CATEGORY_GAMING"),
  categoryGeospatial("CATEGORY_GEOSPATIAL"),
  categoryHealthcareAndLifeScience("CATEGORY_HEALTHCARE_AND_LIFE_SCIENCE"),
  categoryMedia("CATEGORY_MEDIA"),
  categoryPublicSector("CATEGORY_PUBLIC_SECTOR"),
  categoryRetail("CATEGORY_RETAIL"),
  categorySports("CATEGORY_SPORTS"),
  categoryScienceAndResearch("CATEGORY_SCIENCE_AND_RESEARCH"),
  categoryTransportationAndLogistics("CATEGORY_TRANSPORTATION_AND_LOGISTICS"),
  categoryTravelAndTourism("CATEGORY_TRAVEL_AND_TOURISM");

  static ListingCategoriesItemAnalyticshubV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "CATEGORY_UNSPECIFIED" => .categoryUnspecified,
    "CATEGORY_OTHERS" => .categoryOthers,
    "CATEGORY_ADVERTISING_AND_MARKETING" => .categoryAdvertisingAndMarketing,
    "CATEGORY_COMMERCE" => .categoryCommerce,
    "CATEGORY_CLIMATE_AND_ENVIRONMENT" => .categoryClimateAndEnvironment,
    "CATEGORY_DEMOGRAPHICS" => .categoryDemographics,
    "CATEGORY_ECONOMICS" => .categoryEconomics,
    "CATEGORY_EDUCATION" => .categoryEducation,
    "CATEGORY_ENERGY" => .categoryEnergy,
    "CATEGORY_FINANCIAL" => .categoryFinancial,
    "CATEGORY_GAMING" => .categoryGaming,
    "CATEGORY_GEOSPATIAL" => .categoryGeospatial,
    "CATEGORY_HEALTHCARE_AND_LIFE_SCIENCE" => .categoryHealthcareAndLifeScience,
    "CATEGORY_MEDIA" => .categoryMedia,
    "CATEGORY_PUBLIC_SECTOR" => .categoryPublicSector,
    "CATEGORY_RETAIL" => .categoryRetail,
    "CATEGORY_SPORTS" => .categorySports,
    "CATEGORY_SCIENCE_AND_RESEARCH" => .categoryScienceAndResearch,
    "CATEGORY_TRANSPORTATION_AND_LOGISTICS" =>
      .categoryTransportationAndLogistics,
    "CATEGORY_TRAVEL_AND_TOURISM" => .categoryTravelAndTourism,
    _ => throw ArgumentError(
      'Unknown ListingCategoriesItemAnalyticshubV1beta1 value: $value',
    ),
  };
}
