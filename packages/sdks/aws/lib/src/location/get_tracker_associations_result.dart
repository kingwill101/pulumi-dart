// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTrackerAssociations.
class const GetTrackerAssociationsResult({
  /// List of geofence collection ARNs associated to the tracker resource.
  final List<String>? consumerArns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerArns': ?consumerArns,
      'id': ?id,
      'region': ?region,
      'trackerName': ?trackerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerArns: pulumi.decodeOptional(
        map['consumerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      trackerName: pulumi.decodeOptional(
        map['trackerName'],
        pulumi.decodeString,
      ),
    );
  }
}
