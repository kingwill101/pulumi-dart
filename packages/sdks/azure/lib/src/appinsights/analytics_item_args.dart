// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appinsights_analytics_item_analytics_item_args_doc}
/// The set of arguments for AnalyticsItem.
/// {@endtemplate}
/// {@macro pulumi_appinsights_analytics_item_analytics_item_args_doc}
class const AnalyticsItemArgs({
  /// The ID of the Application Insights component on which the Analytics Item exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationInsightsId,

  /// The content for the Analytics Item, for example the query text if `type` is `query`.
  required final pulumi.Input<String> content,

  /// The alias to use for the function. Required when `type` is `function`.
  final pulumi.Input<String?>? functionAlias,

  /// Specifies the name of the Application Insights Analytics Item. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The scope for the Analytics Item. Can be `shared` or `user`. Changing this forces a new resource to be created. Must be `shared` for functions.
  required final pulumi.Input<String> scope,

  /// The type of Analytics Item to create. Can be one of `query`, `function`, `folder`, `recent`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': applicationInsightsId,
      'content': content,
      'functionAlias': ?functionAlias,
      'name': ?name,
      'scope': scope,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
