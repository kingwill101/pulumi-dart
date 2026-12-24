// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_search_solution_use_case_item_retail_v2alpha.dart';
import 'control_solution_types_item_retail_v2alpha.dart';
import 'google_cloud_retail_v2alpha_rule.dart';
import 'google_cloud_retail_v2alpha_search_request_facet_spec.dart';

/// {@template pulumi_retail_v2alpha_control_retail_v2alpha_args_doc}
/// The set of arguments for Control.
/// {@endtemplate}
/// {@macro pulumi_retail_v2alpha_control_retail_v2alpha_args_doc}
class const ControlRetailV2alphaArgs({
  required final pulumi.Input<String> catalogId,

  /// Required. The ID to use for the Control, which will become the final component of the Control's resource name. This value should be 4-63 characters, and valid characters are /a-z-_/.
  required final pulumi.Input<String> controlId,

  /// The human readable control display name. Used in Retail UI. This field must be a UTF-8 encoded string with a length limit of 128 characters. Otherwise, an INVALID_ARGUMENT error is thrown.
  required final pulumi.Input<String> displayName,

  /// A facet specification to perform faceted search. Note that this field is deprecated and will throw NOT_IMPLEMENTED if used for creating a control.
  final pulumi.Input<GoogleCloudRetailV2alphaSearchRequestFacetSpec?>?
  facetSpec,
  final pulumi.Input<String?>? location,

  /// Immutable. Fully qualified name `projects/*/locations/global/catalogs/*/controls/*`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// A rule control - a condition-action pair. Enacts a set action when the condition is triggered. For example: Boost "gShoe" when query full matches "Running Shoes".
  final pulumi.Input<GoogleCloudRetailV2alphaRule?>? rule,

  /// Specifies the use case for the control. Affects what condition fields can be set. Only settable by search controls. Will default to SEARCH_SOLUTION_USE_CASE_SEARCH if not specified. Currently only allow one search_solution_use_case per control.
  final pulumi.Input<List<ControlSearchSolutionUseCaseItemRetailV2alpha>?>?
  searchSolutionUseCase,

  /// Immutable. The solution types that the control is used for. Currently we support setting only one type of solution at creation time. Only `SOLUTION_TYPE_SEARCH` value is supported at the moment. If no solution type is provided at creation time, will default to SOLUTION_TYPE_SEARCH.
  required final pulumi.Input<List<ControlSolutionTypesItemRetailV2alpha>>
  solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'controlId': controlId,
      'displayName': displayName,
      'facetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaSearchRequestFacetSpec,
            Map<String, dynamic>
          >(facetSpec, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'searchSolutionUseCase':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlSearchSolutionUseCaseItemRetailV2alpha>,
            List<String>
          >(
            searchSolutionUseCase,
            (value) =>
                pulumi.Input.encodeList<
                  ControlSearchSolutionUseCaseItemRetailV2alpha,
                  String
                >(value, (value) => value.wireValue),
          ),
      'solutionTypes':
          pulumi.Input.mapInputValue<
            List<ControlSolutionTypesItemRetailV2alpha>,
            List<String>
          >(
            solutionTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ControlSolutionTypesItemRetailV2alpha,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      controlId: pulumi.decodeInput(map['controlId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      facetSpec: pulumi.decodeOptionalObjectInput(
        map['facetSpec'],
        GoogleCloudRetailV2alphaSearchRequestFacetSpec.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        GoogleCloudRetailV2alphaRule.fromMap,
      ),
      searchSolutionUseCase: pulumi.decodeOptionalInput(
        map['searchSolutionUseCase'],
        (value) => pulumi.decodeEnumList(
          value,
          ControlSearchSolutionUseCaseItemRetailV2alpha.fromValue,
        ),
      ),
      solutionTypes: pulumi.decodeInput(
        map['solutionTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          ControlSolutionTypesItemRetailV2alpha.fromValue,
        ),
      ),
    );
  }
}
