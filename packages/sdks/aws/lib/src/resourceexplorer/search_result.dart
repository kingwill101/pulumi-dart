// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'search_resource.dart';
import 'search_resource_count.dart';

/// Result data returned by search.
class const SearchResult({
  /// Query String.
  final String? id,
  final String? queryString,

  /// Amazon Web Services Region in which the resource was created and exists.
  final String? region,

  /// Number of resources that match the query. See `resourceCount` below.
  final List<SearchResourceCount>? resourceCounts,

  /// List of structures that describe the resources that match the query. See `resources` below.
  final List<SearchResource>? resources,
  final String? viewArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'queryString': ?queryString,
      'region': ?region,
      'resourceCounts': ?switch (resourceCounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SearchResourceCount, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SearchResource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'viewArn': ?viewArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      queryString: pulumi.decodeOptional(
        map['queryString'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceCounts: pulumi.decodeOptional(
        map['resourceCounts'],
        (value) => pulumi.decodeObjectList(value, SearchResourceCount.fromMap),
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, SearchResource.fromMap),
      ),
      viewArn: pulumi.decodeOptional(map['viewArn'], pulumi.decodeString),
    );
  }
}
