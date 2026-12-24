// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAssets.
class const GetAssetsResult({
  final String? arn,

  /// List of all the asset IDs found. This data source will fail if none are found.
  final List<String>? assetIds,
  final List<String>? hostIdFilters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final List<String>? statusIdFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assetIds': ?assetIds,
      'hostIdFilters': ?hostIdFilters,
      'id': ?id,
      'region': ?region,
      'statusIdFilters': ?statusIdFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      assetIds: pulumi.decodeOptional(
        map['assetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostIdFilters: pulumi.decodeOptional(
        map['hostIdFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      statusIdFilters: pulumi.decodeOptional(
        map['statusIdFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
