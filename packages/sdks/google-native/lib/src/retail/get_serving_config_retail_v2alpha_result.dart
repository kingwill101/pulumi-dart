// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_search_request_dynamic_facet_spec_response.dart';
import 'google_cloud_retail_v2alpha_search_request_personalization_spec_response.dart';

/// Result data returned by getServingConfig.
class const GetServingConfigRetailV2alphaResult({
  /// Condition boost specifications. If a product matches multiple conditions in the specifications, boost scores from these specifications are all applied and combined in a non-linear way. Maximum number of specifications is 100. Notice that if both ServingConfig.boost_control_ids and SearchRequest.boost_spec are set, the boost conditions from both places are evaluated. If a search request matches multiple boost conditions, the final boost score is equal to the sum of the boost scores from all matched boost conditions. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? boostControlIds,

  /// The human readable serving config display name. Used in Retail UI. This field must be a UTF-8 encoded string with a length limit of 128 characters. Otherwise, an INVALID_ARGUMENT error is returned.
  final String? displayName,

  /// How much diversity to use in recommendation model results e.g. `medium-diversity` or `high-diversity`. Currently supported values: * `no-diversity` * `low-diversity` * `medium-diversity` * `high-diversity` * `auto-diversity` If not specified, we choose default based on recommendation model type. Default value: `no-diversity`. Can only be set if solution_types is SOLUTION_TYPE_RECOMMENDATION.
  final String? diversityLevel,

  /// What kind of diversity to use - data driven or rule based. If unset, the server behavior defaults to RULE_BASED_DIVERSITY.
  final String? diversityType,

  /// Condition do not associate specifications. If multiple do not associate conditions match, all matching do not associate controls in the list will execute. - Order does not matter. - Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? doNotAssociateControlIds,

  /// The specification for dynamically generated facets. Notice that only textual facets can be dynamically generated. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final GoogleCloudRetailV2alphaSearchRequestDynamicFacetSpecResponse?
  dynamicFacetSpec,

  /// Whether to add additional category filters on the `similar-items` model. If not specified, we enable it by default. Allowed values are: * `no-category-match`: No additional filtering of original results from the model and the customer's filters. * `relaxed-category-match`: Only keep results with categories that match at least one item categories in the PredictRequests's context item. * If customer also sends filters in the PredictRequest, then the results will satisfy both conditions (user given and category match). Can only be set if solution_types is SOLUTION_TYPE_RECOMMENDATION.
  final String? enableCategoryFilterLevel,

  /// Facet specifications for faceted search. If empty, no facets are returned. The ids refer to the ids of Control resources with only the Facet control set. These controls are assumed to be in the same Catalog as the ServingConfig. A maximum of 100 values are allowed. Otherwise, an INVALID_ARGUMENT error is returned. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? facetControlIds,

  /// Condition filter specifications. If a product matches multiple conditions in the specifications, filters from these specifications are all applied and combined via the AND operator. Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? filterControlIds,

  /// Condition ignore specifications. If multiple ignore conditions match, all matching ignore controls in the list will execute. - Order does not matter. - Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? ignoreControlIds,

  /// The id of the model in the same Catalog to use at serving time. Currently only RecommendationModels are supported: https://cloud.google.com/retail/recommendations-ai/docs/create-models Can be changed but only to a compatible model (e.g. others-you-may-like CTR to others-you-may-like CVR). Required when solution_types is SOLUTION_TYPE_RECOMMENDATION.
  final String? modelId,

  /// Immutable. Fully qualified name `projects/*/locations/global/catalogs/*/servingConfig/*`
  final String? name,

  /// Condition oneway synonyms specifications. If multiple oneway synonyms conditions match, all matching oneway synonyms controls in the list will execute. Order of controls in the list will not matter. Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? onewaySynonymsControlIds,

  /// The specification for personalization spec. Can only be set if solution_types is SOLUTION_TYPE_SEARCH. Notice that if both ServingConfig.personalization_spec and SearchRequest.personalization_spec are set. SearchRequest.personalization_spec will override ServingConfig.personalization_spec.
  final GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecResponse?
  personalizationSpec,

  /// How much price ranking we want in serving results. Price reranking causes product items with a similar recommendation probability to be ordered by price, with the highest-priced items first. This setting could result in a decrease in click-through and conversion rates. Allowed values are: * `no-price-reranking` * `low-price-reranking` * `medium-price-reranking` * `high-price-reranking` If not specified, we choose default based on model type. Default value: `no-price-reranking`. Can only be set if solution_types is SOLUTION_TYPE_RECOMMENDATION.
  final String? priceRerankingLevel,

  /// Condition redirect specifications. Only the first triggered redirect action is applied, even if multiple apply. Maximum number of specifications is 1000. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? redirectControlIds,

  /// Condition replacement specifications. - Applied according to the order in the list. - A previously replaced term can not be re-replaced. - Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? replacementControlIds,

  /// Immutable. Specifies the solution types that a serving config can be associated with. Currently we support setting only one type of solution.
  final List<String>? solutionTypes,

  /// Condition synonyms specifications. If multiple syonyms conditions match, all matching synonyms control in the list will execute. Order of controls in the list will not matter. Maximum number of specifications is 100. Can only be set if solution_types is SOLUTION_TYPE_SEARCH.
  final List<String>? twowaySynonymsControlIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostControlIds': ?boostControlIds,
      'displayName': ?displayName,
      'diversityLevel': ?diversityLevel,
      'diversityType': ?diversityType,
      'doNotAssociateControlIds': ?doNotAssociateControlIds,
      'dynamicFacetSpec': ?dynamicFacetSpec?.toMap(),
      'enableCategoryFilterLevel': ?enableCategoryFilterLevel,
      'facetControlIds': ?facetControlIds,
      'filterControlIds': ?filterControlIds,
      'ignoreControlIds': ?ignoreControlIds,
      'modelId': ?modelId,
      'name': ?name,
      'onewaySynonymsControlIds': ?onewaySynonymsControlIds,
      'personalizationSpec': ?personalizationSpec?.toMap(),
      'priceRerankingLevel': ?priceRerankingLevel,
      'redirectControlIds': ?redirectControlIds,
      'replacementControlIds': ?replacementControlIds,
      'solutionTypes': ?solutionTypes,
      'twowaySynonymsControlIds': ?twowaySynonymsControlIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostControlIds: pulumi.decodeOptional(
        map['boostControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      diversityLevel: pulumi.decodeOptional(
        map['diversityLevel'],
        pulumi.decodeString,
      ),
      diversityType: pulumi.decodeOptional(
        map['diversityType'],
        pulumi.decodeString,
      ),
      doNotAssociateControlIds: pulumi.decodeOptional(
        map['doNotAssociateControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dynamicFacetSpec: pulumi.decodeNullableObject(
        map['dynamicFacetSpec'],
        GoogleCloudRetailV2alphaSearchRequestDynamicFacetSpecResponse.fromMap,
      ),
      enableCategoryFilterLevel: pulumi.decodeOptional(
        map['enableCategoryFilterLevel'],
        pulumi.decodeString,
      ),
      facetControlIds: pulumi.decodeOptional(
        map['facetControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterControlIds: pulumi.decodeOptional(
        map['filterControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoreControlIds: pulumi.decodeOptional(
        map['ignoreControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelId: pulumi.decodeOptional(map['modelId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onewaySynonymsControlIds: pulumi.decodeOptional(
        map['onewaySynonymsControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      personalizationSpec: pulumi.decodeNullableObject(
        map['personalizationSpec'],
        GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecResponse
            .fromMap,
      ),
      priceRerankingLevel: pulumi.decodeOptional(
        map['priceRerankingLevel'],
        pulumi.decodeString,
      ),
      redirectControlIds: pulumi.decodeOptional(
        map['redirectControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replacementControlIds: pulumi.decodeOptional(
        map['replacementControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      solutionTypes: pulumi.decodeOptional(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      twowaySynonymsControlIds: pulumi.decodeOptional(
        map['twowaySynonymsControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
