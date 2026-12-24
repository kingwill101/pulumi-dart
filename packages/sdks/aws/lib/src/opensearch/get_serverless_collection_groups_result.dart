// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_collection_groups_collection_group_summary.dart';

/// Result data returned by getServerlessCollectionGroups.
class const GetServerlessCollectionGroupsResult({
  /// List of collection group summary objects. See `collectionGroupSummaries` below for details.
  final List<GetServerlessCollectionGroupsCollectionGroupSummary>?
  collectionGroupSummaries,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionGroupSummaries': ?switch (collectionGroupSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerlessCollectionGroupsCollectionGroupSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupSummaries: pulumi.decodeOptional(
        map['collectionGroupSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessCollectionGroupsCollectionGroupSummary.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
