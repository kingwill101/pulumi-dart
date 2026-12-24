// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resources_search_all_result.dart';

/// Result data returned by getResourcesSearchAll.
class const GetResourcesSearchAllCloudassetResult({
  final List<String>? assetTypes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? query,

  /// A list of search results based on provided inputs. Structure is defined below.
  final List<GetResourcesSearchAllResult>? results,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetTypes': ?assetTypes,
      'id': ?id,
      'query': ?query,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcesSearchAllResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetTypes: pulumi.decodeOptional(
        map['assetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourcesSearchAllResult.fromMap),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
