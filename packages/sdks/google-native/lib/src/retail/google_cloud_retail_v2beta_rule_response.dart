// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2beta_condition_response.dart';
import 'google_cloud_retail_v2beta_rule_boost_action_response.dart';
import 'google_cloud_retail_v2beta_rule_do_not_associate_action_response.dart';
import 'google_cloud_retail_v2beta_rule_filter_action_response.dart';
import 'google_cloud_retail_v2beta_rule_force_return_facet_action_response.dart';
import 'google_cloud_retail_v2beta_rule_ignore_action_response.dart';
import 'google_cloud_retail_v2beta_rule_oneway_synonyms_action_response.dart';
import 'google_cloud_retail_v2beta_rule_redirect_action_response.dart';
import 'google_cloud_retail_v2beta_rule_remove_facet_action_response.dart';
import 'google_cloud_retail_v2beta_rule_replacement_action_response.dart';
import 'google_cloud_retail_v2beta_rule_twoway_synonyms_action_response.dart';

/// A rule is a condition-action pair * A condition defines when a rule is to be triggered. * An action specifies what occurs on that trigger. Currently rules only work for controls with SOLUTION_TYPE_SEARCH.
class const GoogleCloudRetailV2betaRuleResponse({
  /// A boost action.
  required final pulumi.Input<GoogleCloudRetailV2betaRuleBoostActionResponse>
  boostAction,

  /// The condition that triggers the rule. If the condition is empty, the rule will always apply.
  required final pulumi.Input<GoogleCloudRetailV2betaConditionResponse>
  condition,

  /// Prevents term from being associated with other terms.
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleDoNotAssociateActionResponse
  >
  doNotAssociateAction,

  /// Filters results.
  required final pulumi.Input<GoogleCloudRetailV2betaRuleFilterActionResponse>
  filterAction,

  /// Force returns an attribute as a facet in the request.
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleForceReturnFacetActionResponse
  >
  forceReturnFacetAction,

  /// Ignores specific terms from query during search.
  required final pulumi.Input<GoogleCloudRetailV2betaRuleIgnoreActionResponse>
  ignoreAction,

  /// Treats specific term as a synonym with a group of terms. Group of terms will not be treated as synonyms with the specific term.
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleOnewaySynonymsActionResponse
  >
  onewaySynonymsAction,

  /// Redirects a shopper to a specific page.
  required final pulumi.Input<GoogleCloudRetailV2betaRuleRedirectActionResponse>
  redirectAction,

  /// Remove an attribute as a facet in the request (if present).
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleRemoveFacetActionResponse
  >
  removeFacetAction,

  /// Replaces specific terms in the query.
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleReplacementActionResponse
  >
  replacementAction,

  /// Treats a set of terms as synonyms of one another.
  required final pulumi.Input<
    GoogleCloudRetailV2betaRuleTwowaySynonymsActionResponse
  >
  twowaySynonymsAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleBoostActionResponse,
            Map<String, dynamic>
          >(boostAction, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'doNotAssociateAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleDoNotAssociateActionResponse,
            Map<String, dynamic>
          >(doNotAssociateAction, (value) => value.toMap()),
      'filterAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleFilterActionResponse,
            Map<String, dynamic>
          >(filterAction, (value) => value.toMap()),
      'forceReturnFacetAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleForceReturnFacetActionResponse,
            Map<String, dynamic>
          >(forceReturnFacetAction, (value) => value.toMap()),
      'ignoreAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleIgnoreActionResponse,
            Map<String, dynamic>
          >(ignoreAction, (value) => value.toMap()),
      'onewaySynonymsAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleOnewaySynonymsActionResponse,
            Map<String, dynamic>
          >(onewaySynonymsAction, (value) => value.toMap()),
      'redirectAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleRedirectActionResponse,
            Map<String, dynamic>
          >(redirectAction, (value) => value.toMap()),
      'removeFacetAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleRemoveFacetActionResponse,
            Map<String, dynamic>
          >(removeFacetAction, (value) => value.toMap()),
      'replacementAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleReplacementActionResponse,
            Map<String, dynamic>
          >(replacementAction, (value) => value.toMap()),
      'twowaySynonymsAction':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaRuleTwowaySynonymsActionResponse,
            Map<String, dynamic>
          >(twowaySynonymsAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostAction: pulumi.decodeObjectInput(
        map['boostAction'],
        GoogleCloudRetailV2betaRuleBoostActionResponse.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GoogleCloudRetailV2betaConditionResponse.fromMap,
      ),
      doNotAssociateAction: pulumi.decodeObjectInput(
        map['doNotAssociateAction'],
        GoogleCloudRetailV2betaRuleDoNotAssociateActionResponse.fromMap,
      ),
      filterAction: pulumi.decodeObjectInput(
        map['filterAction'],
        GoogleCloudRetailV2betaRuleFilterActionResponse.fromMap,
      ),
      forceReturnFacetAction: pulumi.decodeObjectInput(
        map['forceReturnFacetAction'],
        GoogleCloudRetailV2betaRuleForceReturnFacetActionResponse.fromMap,
      ),
      ignoreAction: pulumi.decodeObjectInput(
        map['ignoreAction'],
        GoogleCloudRetailV2betaRuleIgnoreActionResponse.fromMap,
      ),
      onewaySynonymsAction: pulumi.decodeObjectInput(
        map['onewaySynonymsAction'],
        GoogleCloudRetailV2betaRuleOnewaySynonymsActionResponse.fromMap,
      ),
      redirectAction: pulumi.decodeObjectInput(
        map['redirectAction'],
        GoogleCloudRetailV2betaRuleRedirectActionResponse.fromMap,
      ),
      removeFacetAction: pulumi.decodeObjectInput(
        map['removeFacetAction'],
        GoogleCloudRetailV2betaRuleRemoveFacetActionResponse.fromMap,
      ),
      replacementAction: pulumi.decodeObjectInput(
        map['replacementAction'],
        GoogleCloudRetailV2betaRuleReplacementActionResponse.fromMap,
      ),
      twowaySynonymsAction: pulumi.decodeObjectInput(
        map['twowaySynonymsAction'],
        GoogleCloudRetailV2betaRuleTwowaySynonymsActionResponse.fromMap,
      ),
    );
  }
}
