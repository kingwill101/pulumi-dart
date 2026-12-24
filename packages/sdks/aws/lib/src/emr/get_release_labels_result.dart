// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_release_labels_filters.dart';

/// Result data returned by getReleaseLabels.
class const GetReleaseLabelsResult({
  final GetReleaseLabelsFilters? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Returned release labels.
  final List<String>? releaseLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?filters?.toMap(),
      'id': ?id,
      'region': ?region,
      'releaseLabels': ?releaseLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeNullableObject(
        map['filters'],
        GetReleaseLabelsFilters.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      releaseLabels: pulumi.decodeOptional(
        map['releaseLabels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
