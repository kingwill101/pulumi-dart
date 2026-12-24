// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_rule_response.dart';
import 'google_cloud_retail_v2alpha_search_request_facet_spec_response.dart';

/// Result data returned by getControl.
class const GetControlRetailV2alphaResult({
  /// List of serving config ids that are associated with this control in the same Catalog. Note the association is managed via the ServingConfig, this is an output only denormalized view.
  final List<String>? associatedServingConfigIds,

  /// The human readable control display name. Used in Retail UI. This field must be a UTF-8 encoded string with a length limit of 128 characters. Otherwise, an INVALID_ARGUMENT error is thrown.
  final String? displayName,

  /// A facet specification to perform faceted search. Note that this field is deprecated and will throw NOT_IMPLEMENTED if used for creating a control.
  final GoogleCloudRetailV2alphaSearchRequestFacetSpecResponse? facetSpec,

  /// Immutable. Fully qualified name `projects/*/locations/global/catalogs/*/controls/*`
  final String? name,

  /// A rule control - a condition-action pair. Enacts a set action when the condition is triggered. For example: Boost "gShoe" when query full matches "Running Shoes".
  final GoogleCloudRetailV2alphaRuleResponse? rule,

  /// Specifies the use case for the control. Affects what condition fields can be set. Only settable by search controls. Will default to SEARCH_SOLUTION_USE_CASE_SEARCH if not specified. Currently only allow one search_solution_use_case per control.
  final List<String>? searchSolutionUseCase,

  /// Immutable. The solution types that the control is used for. Currently we support setting only one type of solution at creation time. Only `SOLUTION_TYPE_SEARCH` value is supported at the moment. If no solution type is provided at creation time, will default to SOLUTION_TYPE_SEARCH.
  final List<String>? solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedServingConfigIds': ?associatedServingConfigIds,
      'displayName': ?displayName,
      'facetSpec': ?facetSpec?.toMap(),
      'name': ?name,
      'rule': ?rule?.toMap(),
      'searchSolutionUseCase': ?searchSolutionUseCase,
      'solutionTypes': ?solutionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedServingConfigIds: pulumi.decodeOptional(
        map['associatedServingConfigIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      facetSpec: pulumi.decodeNullableObject(
        map['facetSpec'],
        GoogleCloudRetailV2alphaSearchRequestFacetSpecResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rule: pulumi.decodeNullableObject(
        map['rule'],
        GoogleCloudRetailV2alphaRuleResponse.fromMap,
      ),
      searchSolutionUseCase: pulumi.decodeOptional(
        map['searchSolutionUseCase'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      solutionTypes: pulumi.decodeOptional(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
