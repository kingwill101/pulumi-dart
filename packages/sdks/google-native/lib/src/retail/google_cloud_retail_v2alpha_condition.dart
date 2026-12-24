// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_condition_query_term.dart';
import 'google_cloud_retail_v2alpha_condition_time_range.dart';

/// Metadata that is used to define a condition that triggers an action. A valid condition must specify at least one of 'query_terms' or 'products_filter'. If multiple fields are specified, the condition is met if all the fields are satisfied e.g. if a set of query terms and product_filter are set, then only items matching the product_filter for requests with a query matching the query terms wil get boosted.
class const GoogleCloudRetailV2alphaCondition({
  /// Range of time(s) specifying when Condition is active. Condition true if any time range matches.
  final pulumi.Input<List<GoogleCloudRetailV2alphaConditionTimeRange>?>?
  activeTimeRange,

  /// Used to support browse uses cases. A list (up to 10 entries) of categories or departments. The format should be the same as UserEvent.page_categories;
  final pulumi.Input<List<String>?>? pageCategories,

  /// A list (up to 10 entries) of terms to match the query on. If not specified, match all queries. If many query terms are specified, the condition is matched if any of the terms is a match (i.e. using the OR operator).
  final pulumi.Input<List<GoogleCloudRetailV2alphaConditionQueryTerm>?>?
  queryTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeTimeRange':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudRetailV2alphaConditionTimeRange>,
            List<Map<String, dynamic>>
          >(
            activeTimeRange,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaConditionTimeRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pageCategories': ?pageCategories,
      'queryTerms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudRetailV2alphaConditionQueryTerm>,
            List<Map<String, dynamic>>
          >(
            queryTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaConditionQueryTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeTimeRange: pulumi.decodeOptionalInput(
        map['activeTimeRange'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaConditionTimeRange.fromMap,
        ),
      ),
      pageCategories: pulumi.decodeOptionalInput(
        map['pageCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTerms: pulumi.decodeOptionalInput(
        map['queryTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaConditionQueryTerm.fromMap,
        ),
      ),
    );
  }
}
