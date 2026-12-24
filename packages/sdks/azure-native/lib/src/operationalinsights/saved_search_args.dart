// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag.dart';

/// {@template pulumi_operationalinsights_saved_search_args_doc}
/// The set of arguments for SavedSearch.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_saved_search_args_doc}
class const SavedSearchArgs({
  /// The category of the saved search. This helps the user to find a saved search faster.
  required final pulumi.Input<String> category,

  /// Saved search display name.
  required final pulumi.Input<String> displayName,

  /// The function alias if query serves as a function.
  final pulumi.Input<String?>? functionAlias,

  /// The optional function parameters if query serves as a function. Value should be in the following format: 'param-name1:type1 = default_value1, param-name2:type2 = default_value2'. For more examples and proper syntax please refer to https://docs.microsoft.com/en-us/azure/kusto/query/functions/user-defined-functions.
  final pulumi.Input<String?>? functionParameters,

  /// The query expression for the saved search.
  required final pulumi.Input<String> query,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The id of the saved search.
  final pulumi.Input<String?>? savedSearchId,

  /// The tags attached to the saved search.
  final pulumi.Input<List<Tag>?>? tags,

  /// The version number of the query language. The current version is 2 and is the default.
  final pulumi.Input<double?>? version,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'displayName': displayName,
      'functionAlias': ?functionAlias,
      'functionParameters': ?functionParameters,
      'query': query,
      'resourceGroupName': resourceGroupName,
      'savedSearchId': ?savedSearchId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'version': ?version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      functionParameters: pulumi.decodeOptionalInput(
        map['functionParameters'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      savedSearchId: pulumi.decodeOptionalInput(
        map['savedSearchId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeNumber),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
