// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_condition_query_term_response.dart';
import 'google_cloud_retail_v2alpha_condition_time_range_response.dart';

/// Metadata that is used to define a condition that triggers an action. A valid condition must specify at least one of 'query_terms' or 'products_filter'. If multiple fields are specified, the condition is met if all the fields are satisfied e.g. if a set of query terms and product_filter are set, then only items matching the product_filter for requests with a query matching the query terms wil get boosted.
class const GoogleCloudRetailV2alphaConditionResponse({
  /// Range of time(s) specifying when Condition is active. Condition true if any time range matches.
  required final pulumi.Input<
    List<GoogleCloudRetailV2alphaConditionTimeRangeResponse>
  >
  activeTimeRange,

  /// Used to support browse uses cases. A list (up to 10 entries) of categories or departments. The format should be the same as UserEvent.page_categories;
  required final pulumi.Input<List<String>> pageCategories,

  /// A list (up to 10 entries) of terms to match the query on. If not specified, match all queries. If many query terms are specified, the condition is matched if any of the terms is a match (i.e. using the OR operator).
  required final pulumi.Input<
    List<GoogleCloudRetailV2alphaConditionQueryTermResponse>
  >
  queryTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeTimeRange':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRetailV2alphaConditionTimeRangeResponse>,
            List<Map<String, dynamic>>
          >(
            activeTimeRange,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaConditionTimeRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pageCategories': pageCategories,
      'queryTerms':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRetailV2alphaConditionQueryTermResponse>,
            List<Map<String, dynamic>>
          >(
            queryTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaConditionQueryTermResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeTimeRange: pulumi.decodeInput(
        map['activeTimeRange'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaConditionTimeRangeResponse.fromMap,
        ),
      ),
      pageCategories: pulumi.decodeInput(
        map['pageCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTerms: pulumi.decodeInput(
        map['queryTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaConditionQueryTermResponse.fromMap,
        ),
      ),
    );
  }
}
