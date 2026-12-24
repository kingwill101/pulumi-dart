// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SavedSearch resources.
class const SavedSearchState({
  /// The category that the Saved Search will be listed under. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? category,

  /// The name that Saved Search will be displayed as. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? displayName,

  /// The function alias if the query serves as a function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionAlias,

  /// The function parameters if the query serves as a function. Changing this forces a new resource to be created. For more examples and proper syntax please refer to [this document](https://learn.microsoft.com/en-us/azure/data-explorer/kusto/query/functions/user-defined-functions).
  final pulumi.Input<List<String>?>? functionParameters,

  /// Specifies the ID of the Log Analytics Workspace that the Saved Search will be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// Specifies the name of the Log Analytics Saved Search. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The query expression for the saved search. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? query,

  /// A mapping of tags which should be assigned to the Logs Analytics Saved Search. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'displayName': ?displayName,
      'functionAlias': ?functionAlias,
      'functionParameters': ?functionParameters,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'name': ?name,
      'query': ?query,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      functionParameters: pulumi.decodeOptionalInput(
        map['functionParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
