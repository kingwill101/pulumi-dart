// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_condition.dart';
import 'google_cloud_retail_v2alpha_rule_boost_action.dart';
import 'google_cloud_retail_v2alpha_rule_do_not_associate_action.dart';
import 'google_cloud_retail_v2alpha_rule_filter_action.dart';
import 'google_cloud_retail_v2alpha_rule_force_return_facet_action.dart';
import 'google_cloud_retail_v2alpha_rule_ignore_action.dart';
import 'google_cloud_retail_v2alpha_rule_oneway_synonyms_action.dart';
import 'google_cloud_retail_v2alpha_rule_redirect_action.dart';
import 'google_cloud_retail_v2alpha_rule_remove_facet_action.dart';
import 'google_cloud_retail_v2alpha_rule_replacement_action.dart';
import 'google_cloud_retail_v2alpha_rule_twoway_synonyms_action.dart';

/// A rule is a condition-action pair * A condition defines when a rule is to be triggered. * An action specifies what occurs on that trigger. Currently rules only work for controls with SOLUTION_TYPE_SEARCH.
class const GoogleCloudRetailV2alphaRule({
  /// A boost action.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleBoostAction?>? boostAction,

  /// The condition that triggers the rule. If the condition is empty, the rule will always apply.
  required final pulumi.Input<GoogleCloudRetailV2alphaCondition> condition,

  /// Prevents term from being associated with other terms.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleDoNotAssociateAction?>?
  doNotAssociateAction,

  /// Filters results.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleFilterAction?>? filterAction,

  /// Force returns an attribute as a facet in the request.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleForceReturnFacetAction?>?
  forceReturnFacetAction,

  /// Ignores specific terms from query during search.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleIgnoreAction?>? ignoreAction,

  /// Treats specific term as a synonym with a group of terms. Group of terms will not be treated as synonyms with the specific term.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleOnewaySynonymsAction?>?
  onewaySynonymsAction,

  /// Redirects a shopper to a specific page.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleRedirectAction?>?
  redirectAction,

  /// Remove an attribute as a facet in the request (if present).
  final pulumi.Input<GoogleCloudRetailV2alphaRuleRemoveFacetAction?>?
  removeFacetAction,

  /// Replaces specific terms in the query.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleReplacementAction?>?
  replacementAction,

  /// Treats a set of terms as synonyms of one another.
  final pulumi.Input<GoogleCloudRetailV2alphaRuleTwowaySynonymsAction?>?
  twowaySynonymsAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleBoostAction,
            Map<String, dynamic>
          >(boostAction, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'doNotAssociateAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleDoNotAssociateAction,
            Map<String, dynamic>
          >(doNotAssociateAction, (value) => value.toMap()),
      'filterAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleFilterAction,
            Map<String, dynamic>
          >(filterAction, (value) => value.toMap()),
      'forceReturnFacetAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleForceReturnFacetAction,
            Map<String, dynamic>
          >(forceReturnFacetAction, (value) => value.toMap()),
      'ignoreAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleIgnoreAction,
            Map<String, dynamic>
          >(ignoreAction, (value) => value.toMap()),
      'onewaySynonymsAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleOnewaySynonymsAction,
            Map<String, dynamic>
          >(onewaySynonymsAction, (value) => value.toMap()),
      'redirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleRedirectAction,
            Map<String, dynamic>
          >(redirectAction, (value) => value.toMap()),
      'removeFacetAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleRemoveFacetAction,
            Map<String, dynamic>
          >(removeFacetAction, (value) => value.toMap()),
      'replacementAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleReplacementAction,
            Map<String, dynamic>
          >(replacementAction, (value) => value.toMap()),
      'twowaySynonymsAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaRuleTwowaySynonymsAction,
            Map<String, dynamic>
          >(twowaySynonymsAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostAction: pulumi.decodeOptionalObjectInput(
        map['boostAction'],
        GoogleCloudRetailV2alphaRuleBoostAction.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GoogleCloudRetailV2alphaCondition.fromMap,
      ),
      doNotAssociateAction: pulumi.decodeOptionalObjectInput(
        map['doNotAssociateAction'],
        GoogleCloudRetailV2alphaRuleDoNotAssociateAction.fromMap,
      ),
      filterAction: pulumi.decodeOptionalObjectInput(
        map['filterAction'],
        GoogleCloudRetailV2alphaRuleFilterAction.fromMap,
      ),
      forceReturnFacetAction: pulumi.decodeOptionalObjectInput(
        map['forceReturnFacetAction'],
        GoogleCloudRetailV2alphaRuleForceReturnFacetAction.fromMap,
      ),
      ignoreAction: pulumi.decodeOptionalObjectInput(
        map['ignoreAction'],
        GoogleCloudRetailV2alphaRuleIgnoreAction.fromMap,
      ),
      onewaySynonymsAction: pulumi.decodeOptionalObjectInput(
        map['onewaySynonymsAction'],
        GoogleCloudRetailV2alphaRuleOnewaySynonymsAction.fromMap,
      ),
      redirectAction: pulumi.decodeOptionalObjectInput(
        map['redirectAction'],
        GoogleCloudRetailV2alphaRuleRedirectAction.fromMap,
      ),
      removeFacetAction: pulumi.decodeOptionalObjectInput(
        map['removeFacetAction'],
        GoogleCloudRetailV2alphaRuleRemoveFacetAction.fromMap,
      ),
      replacementAction: pulumi.decodeOptionalObjectInput(
        map['replacementAction'],
        GoogleCloudRetailV2alphaRuleReplacementAction.fromMap,
      ),
      twowaySynonymsAction: pulumi.decodeOptionalObjectInput(
        map['twowaySynonymsAction'],
        GoogleCloudRetailV2alphaRuleTwowaySynonymsAction.fromMap,
      ),
    );
  }
}
