// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Result data returned by getSavedSearch.
class const GetSavedSearchResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The category of the saved search. This helps the user to find a saved search faster.
  final String? category,

  /// Saved search display name.
  final String? displayName,

  /// The ETag of the saved search. To override an existing saved search, use "*" or specify the current Etag
  final String? etag,

  /// The function alias if query serves as a function.
  final String? functionAlias,

  /// The optional function parameters if query serves as a function. Value should be in the following format: 'param-name1:type1 = default_value1, param-name2:type2 = default_value2'. For more examples and proper syntax please refer to https://docs.microsoft.com/en-us/azure/kusto/query/functions/user-defined-functions.
  final String? functionParameters,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The query expression for the saved search.
  final String? query,

  /// The tags attached to the saved search.
  final List<TagResponse>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version number of the query language. The current version is 2 and is the default.
  final double? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'category': ?category,
      'displayName': ?displayName,
      'etag': ?etag,
      'functionAlias': ?functionAlias,
      'functionParameters': ?functionParameters,
      'id': ?id,
      'name': ?name,
      'query': ?query,
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      functionAlias: pulumi.decodeOptional(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      functionParameters: pulumi.decodeOptional(
        map['functionParameters'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
