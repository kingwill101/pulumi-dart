// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AnalyticsItem resources.
class const AnalyticsItemState({
  /// The ID of the Application Insights component on which the Analytics Item exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationInsightsId,

  /// The content for the Analytics Item, for example the query text if `type` is `query`.
  final pulumi.Input<String?>? content,

  /// The alias to use for the function. Required when `type` is `function`.
  final pulumi.Input<String?>? functionAlias,

  /// Specifies the name of the Application Insights Analytics Item. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The scope for the Analytics Item. Can be `shared` or `user`. Changing this forces a new resource to be created. Must be `shared` for functions.
  final pulumi.Input<String?>? scope,

  /// A string containing the time the Analytics Item was created.
  final pulumi.Input<String?>? timeCreated,

  /// A string containing the time the Analytics Item was last modified.
  final pulumi.Input<String?>? timeModified,

  /// The type of Analytics Item to create. Can be one of `query`, `function`, `folder`, `recent`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// A string indicating the version of the query format
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': ?applicationInsightsId,
      'content': ?content,
      'functionAlias': ?functionAlias,
      'name': ?name,
      'scope': ?scope,
      'timeCreated': ?timeCreated,
      'timeModified': ?timeModified,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeOptionalInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      timeModified: pulumi.decodeOptionalInput(
        map['timeModified'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
