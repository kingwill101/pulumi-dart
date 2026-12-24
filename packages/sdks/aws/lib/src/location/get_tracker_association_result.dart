// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTrackerAssociation.
class const GetTrackerAssociationResult({
  final String? consumerArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerArn': ?consumerArn,
      'id': ?id,
      'region': ?region,
      'trackerName': ?trackerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerArn: pulumi.decodeOptional(
        map['consumerArn'],
        pulumi.decodeString,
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
