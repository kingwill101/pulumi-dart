// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_condition_response.dart';
import 'google_cloud_retail_v2alpha_rule_boost_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_do_not_associate_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_filter_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_force_return_facet_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_ignore_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_oneway_synonyms_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_redirect_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_remove_facet_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_replacement_action_response.dart';
import 'google_cloud_retail_v2alpha_rule_twoway_synonyms_action_response.dart';

/// A rule is a condition-action pair * A condition defines when a rule is to be triggered. * An action specifies what occurs on that trigger. Currently rules only work for controls with SOLUTION_TYPE_SEARCH.
class const GoogleCloudRetailV2alphaRuleResponse({
  /// A boost action.
  required final pulumi.Input<GoogleCloudRetailV2alphaRuleBoostActionResponse>
  boostAction,

  /// The condition that triggers the rule. If the condition is empty, the rule will always apply.
  required final pulumi.Input<GoogleCloudRetailV2alphaConditionResponse>
  condition,

  /// Prevents term from being associated with other terms.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleDoNotAssociateActionResponse
  >
  doNotAssociateAction,

  /// Filters results.
  required final pulumi.Input<GoogleCloudRetailV2alphaRuleFilterActionResponse>
  filterAction,

  /// Force returns an attribute as a facet in the request.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleForceReturnFacetActionResponse
  >
  forceReturnFacetAction,

  /// Ignores specific terms from query during search.
  required final pulumi.Input<GoogleCloudRetailV2alphaRuleIgnoreActionResponse>
  ignoreAction,

  /// Treats specific term as a synonym with a group of terms. Group of terms will not be treated as synonyms with the specific term.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleOnewaySynonymsActionResponse
  >
  onewaySynonymsAction,

  /// Redirects a shopper to a specific page.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleRedirectActionResponse
  >
  redirectAction,

  /// Remove an attribute as a facet in the request (if present).
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleRemoveFacetActionResponse
  >
  removeFacetAction,

  /// Replaces specific terms in the query.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleReplacementActionResponse
  >
  replacementAction,

  /// Treats a set of terms as synonyms of one another.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaRuleTwowaySynonymsActionResponse
  >
  twowaySynonymsAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleBoostActionResponse,
            Map<String, dynamic>
          >(boostAction, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'doNotAssociateAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleDoNotAssociateActionResponse,
            Map<String, dynamic>
          >(doNotAssociateAction, (value) => value.toMap()),
      'filterAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleFilterActionResponse,
            Map<String, dynamic>
          >(filterAction, (value) => value.toMap()),
      'forceReturnFacetAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleForceReturnFacetActionResponse,
            Map<String, dynamic>
          >(forceReturnFacetAction, (value) => value.toMap()),
      'ignoreAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleIgnoreActionResponse,
            Map<String, dynamic>
          >(ignoreAction, (value) => value.toMap()),
      'onewaySynonymsAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleOnewaySynonymsActionResponse,
            Map<String, dynamic>
          >(onewaySynonymsAction, (value) => value.toMap()),
      'redirectAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleRedirectActionResponse,
            Map<String, dynamic>
          >(redirectAction, (value) => value.toMap()),
      'removeFacetAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleRemoveFacetActionResponse,
            Map<String, dynamic>
          >(removeFacetAction, (value) => value.toMap()),
      'replacementAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleReplacementActionResponse,
            Map<String, dynamic>
          >(replacementAction, (value) => value.toMap()),
      'twowaySynonymsAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaRuleTwowaySynonymsActionResponse,
            Map<String, dynamic>
          >(twowaySynonymsAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostAction: pulumi.decodeObjectInput(
        map['boostAction'],
        GoogleCloudRetailV2alphaRuleBoostActionResponse.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GoogleCloudRetailV2alphaConditionResponse.fromMap,
      ),
      doNotAssociateAction: pulumi.decodeObjectInput(
        map['doNotAssociateAction'],
        GoogleCloudRetailV2alphaRuleDoNotAssociateActionResponse.fromMap,
      ),
      filterAction: pulumi.decodeObjectInput(
        map['filterAction'],
        GoogleCloudRetailV2alphaRuleFilterActionResponse.fromMap,
      ),
      forceReturnFacetAction: pulumi.decodeObjectInput(
        map['forceReturnFacetAction'],
        GoogleCloudRetailV2alphaRuleForceReturnFacetActionResponse.fromMap,
      ),
      ignoreAction: pulumi.decodeObjectInput(
        map['ignoreAction'],
        GoogleCloudRetailV2alphaRuleIgnoreActionResponse.fromMap,
      ),
      onewaySynonymsAction: pulumi.decodeObjectInput(
        map['onewaySynonymsAction'],
        GoogleCloudRetailV2alphaRuleOnewaySynonymsActionResponse.fromMap,
      ),
      redirectAction: pulumi.decodeObjectInput(
        map['redirectAction'],
        GoogleCloudRetailV2alphaRuleRedirectActionResponse.fromMap,
      ),
      removeFacetAction: pulumi.decodeObjectInput(
        map['removeFacetAction'],
        GoogleCloudRetailV2alphaRuleRemoveFacetActionResponse.fromMap,
      ),
      replacementAction: pulumi.decodeObjectInput(
        map['replacementAction'],
        GoogleCloudRetailV2alphaRuleReplacementActionResponse.fromMap,
      ),
      twowaySynonymsAction: pulumi.decodeObjectInput(
        map['twowaySynonymsAction'],
        GoogleCloudRetailV2alphaRuleTwowaySynonymsActionResponse.fromMap,
      ),
    );
  }
}
