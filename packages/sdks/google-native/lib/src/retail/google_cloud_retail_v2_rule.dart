// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2_condition.dart';
import 'google_cloud_retail_v2_rule_boost_action.dart';
import 'google_cloud_retail_v2_rule_do_not_associate_action.dart';
import 'google_cloud_retail_v2_rule_filter_action.dart';
import 'google_cloud_retail_v2_rule_force_return_facet_action.dart';
import 'google_cloud_retail_v2_rule_ignore_action.dart';
import 'google_cloud_retail_v2_rule_oneway_synonyms_action.dart';
import 'google_cloud_retail_v2_rule_redirect_action.dart';
import 'google_cloud_retail_v2_rule_remove_facet_action.dart';
import 'google_cloud_retail_v2_rule_replacement_action.dart';
import 'google_cloud_retail_v2_rule_twoway_synonyms_action.dart';

/// A rule is a condition-action pair * A condition defines when a rule is to be triggered. * An action specifies what occurs on that trigger. Currently rules only work for controls with SOLUTION_TYPE_SEARCH.
class const GoogleCloudRetailV2Rule({
  /// A boost action.
  final pulumi.Input<GoogleCloudRetailV2RuleBoostAction?>? boostAction,

  /// The condition that triggers the rule. If the condition is empty, the rule will always apply.
  required final pulumi.Input<GoogleCloudRetailV2Condition> condition,

  /// Prevents term from being associated with other terms.
  final pulumi.Input<GoogleCloudRetailV2RuleDoNotAssociateAction?>?
  doNotAssociateAction,

  /// Filters results.
  final pulumi.Input<GoogleCloudRetailV2RuleFilterAction?>? filterAction,

  /// Force returns an attribute as a facet in the request.
  final pulumi.Input<GoogleCloudRetailV2RuleForceReturnFacetAction?>?
  forceReturnFacetAction,

  /// Ignores specific terms from query during search.
  final pulumi.Input<GoogleCloudRetailV2RuleIgnoreAction?>? ignoreAction,

  /// Treats specific term as a synonym with a group of terms. Group of terms will not be treated as synonyms with the specific term.
  final pulumi.Input<GoogleCloudRetailV2RuleOnewaySynonymsAction?>?
  onewaySynonymsAction,

  /// Redirects a shopper to a specific page.
  final pulumi.Input<GoogleCloudRetailV2RuleRedirectAction?>? redirectAction,

  /// Remove an attribute as a facet in the request (if present).
  final pulumi.Input<GoogleCloudRetailV2RuleRemoveFacetAction?>?
  removeFacetAction,

  /// Replaces specific terms in the query.
  final pulumi.Input<GoogleCloudRetailV2RuleReplacementAction?>?
  replacementAction,

  /// Treats a set of terms as synonyms of one another.
  final pulumi.Input<GoogleCloudRetailV2RuleTwowaySynonymsAction?>?
  twowaySynonymsAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleBoostAction,
            Map<String, dynamic>
          >(boostAction, (value) => value.toMap()),
      'condition':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2Condition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'doNotAssociateAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleDoNotAssociateAction,
            Map<String, dynamic>
          >(doNotAssociateAction, (value) => value.toMap()),
      'filterAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleFilterAction,
            Map<String, dynamic>
          >(filterAction, (value) => value.toMap()),
      'forceReturnFacetAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleForceReturnFacetAction,
            Map<String, dynamic>
          >(forceReturnFacetAction, (value) => value.toMap()),
      'ignoreAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleIgnoreAction,
            Map<String, dynamic>
          >(ignoreAction, (value) => value.toMap()),
      'onewaySynonymsAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleOnewaySynonymsAction,
            Map<String, dynamic>
          >(onewaySynonymsAction, (value) => value.toMap()),
      'redirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleRedirectAction,
            Map<String, dynamic>
          >(redirectAction, (value) => value.toMap()),
      'removeFacetAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleRemoveFacetAction,
            Map<String, dynamic>
          >(removeFacetAction, (value) => value.toMap()),
      'replacementAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleReplacementAction,
            Map<String, dynamic>
          >(replacementAction, (value) => value.toMap()),
      'twowaySynonymsAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2RuleTwowaySynonymsAction,
            Map<String, dynamic>
          >(twowaySynonymsAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostAction: pulumi.decodeOptionalObjectInput(
        map['boostAction'],
        GoogleCloudRetailV2RuleBoostAction.fromMap,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GoogleCloudRetailV2Condition.fromMap,
      ),
      doNotAssociateAction: pulumi.decodeOptionalObjectInput(
        map['doNotAssociateAction'],
        GoogleCloudRetailV2RuleDoNotAssociateAction.fromMap,
      ),
      filterAction: pulumi.decodeOptionalObjectInput(
        map['filterAction'],
        GoogleCloudRetailV2RuleFilterAction.fromMap,
      ),
      forceReturnFacetAction: pulumi.decodeOptionalObjectInput(
        map['forceReturnFacetAction'],
        GoogleCloudRetailV2RuleForceReturnFacetAction.fromMap,
      ),
      ignoreAction: pulumi.decodeOptionalObjectInput(
        map['ignoreAction'],
        GoogleCloudRetailV2RuleIgnoreAction.fromMap,
      ),
      onewaySynonymsAction: pulumi.decodeOptionalObjectInput(
        map['onewaySynonymsAction'],
        GoogleCloudRetailV2RuleOnewaySynonymsAction.fromMap,
      ),
      redirectAction: pulumi.decodeOptionalObjectInput(
        map['redirectAction'],
        GoogleCloudRetailV2RuleRedirectAction.fromMap,
      ),
      removeFacetAction: pulumi.decodeOptionalObjectInput(
        map['removeFacetAction'],
        GoogleCloudRetailV2RuleRemoveFacetAction.fromMap,
      ),
      replacementAction: pulumi.decodeOptionalObjectInput(
        map['replacementAction'],
        GoogleCloudRetailV2RuleReplacementAction.fromMap,
      ),
      twowaySynonymsAction: pulumi.decodeOptionalObjectInput(
        map['twowaySynonymsAction'],
        GoogleCloudRetailV2RuleTwowaySynonymsAction.fromMap,
      ),
    );
  }
}
